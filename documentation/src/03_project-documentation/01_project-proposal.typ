#import "../custom.typ": *

#set heading(outlined: false)

*Project name:* #project-name

==== Team Members

#(
  authors
    .map(a => [
      + #a.name (#link("mailto:" + a.email, a.email))
    ])
    .join()
)

==== Availabilities

#table(
  columns: 6,
  align: center,
  stroke: 0.5pt,
  fill: (x, y) => if y == 5 or y == 10 or y == 11 {
    rgb("#EFEFEF")
  },
  [Time slot], [Mon], [Tue], [Wed], [Thu], [Fri],
  [08h00-09h00], [-],    [-],    [-],    [-],    [-],
  [09h00-10h00], [-],    [-],    [-],    [-],    [-],
  [10h00-11h00], [-],    [-],    [-],    [-],    [-],
  [11h00-12h00], [-],    [-],    [-],    [-],    [-],
  [12h00-13h00], [(XR)], [(XR)], [(XR)], [-],    [-],
  [13h00-14h00], [-],    [-],    [-],    [-],    [-],
  [14h00-15h00], [-],    [-],    [-],    [-],    [-],
  [15h00-16h00], [XR],   [-],    [-],    [-],    [-],
  [16h00-17h00], [XR],   [-],    [-],    [-],    [-],
  [17h00-18h00], [XR],   [-],    [XO],   [-],    [-],
  [18h00-19h00], [XR],   [-],    [XO],   [-],    [-],
)

#instructions[
  Please mark ALL time slots during which every team member can attend review
  meetings.

  #table(
    columns: 2,
    align: (center, left),
    stroke: 0.5pt,
    [XO], [Slot available online],
    [XR], [Slot available in Rapperswil],
    [XS], [Slot available in St. Gallen],
    [(XO)], [Slot available online, but not optimal],
    [(XR)], [Slot available in Rapperswil, but not optimal],
    [(XS)], [Slot available in St. Gallen, but not optimal],
    [-], [Slot not available],
  )

  Having a slot available on campus automatically implies that this slot is
  also available online. The more slots that are available, the more likely it
  is that you will get an optimal slot and coach assignment. You are required
  to have a minimum of 5 slots available, with at least 3 of these slots in
  person on campus, during regular working hours (08h-12h, 13h-17h) to be
  eligible to form a team.
]

==== Vision

#instructions[
  A short (1-2 paragraph) description of your project idea: the problem you
  want to solve, for whom, and why you think that this is important.
]

An open source alternative to #link("https://uptimerobot.com/")[uptime robot]
which monitors services and hosts, sends notifications on certain events and
provides a web-UI for the administrators of said services to configure the monitoring behavior,
as well as a public-facing endpoint and web-UI for users to view the
uptime of the services.

The problem to be solved is an essential challenge for all software developers
and sysadmins -- keeping an eye on the uptime of all running services and noticing
if something is wrong as soon as it happens. An added bonus for the users is
that they can see whether the service they're using is currently up or if the
problem they're facing is client-related.

==== Proposed Realisation

#instructions[
  A short (1 paragraph) description of the technologies, languages and
  frameworks that you plan to use to realise your project. Your choices at
  this point are not binding, but need to be plausible.
]

The backend will be written in rust, probably using
#link("https://www.sea-ql.org/SeaORM/")[sea-orm], which provides seamless
integration with different Databases (with PostgreSQL being the primary choice
in our case) as well as easy-to-use abstractions for ORM, Auth and data-driven
REST as well as GraphQL API endpoints.
The frontends will be written in HTML, TypeScript and SCSS aided by the Vue
framework.
