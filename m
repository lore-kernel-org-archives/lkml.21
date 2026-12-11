Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007221;
	b=X8Sbz0piQ1qpiukcMTcAmG9egwgo5tN+ttxa9dTi0ZHiNP5V76TjAQ1hnLl8fat8xj9Y
	 qvNYtxne+WDL9aodybNozIOZOnM/4XHwCuqhMZ5AXd26G/fyI+UaxTiGexPW3Z501jSv4
	 lNIyuujCM1CE+0fE1nBZru3kSdnvqLL902/wP776zpse/FASjnfqNu4BiTsrB+rKqRmB6
	 /IlF50V6t7yMBwNnRmDH7G9y5mXM8h5oxdX/1I9Vi+nBprxYt/QNjh2/8YLE8AJth6nC4
	 nAnUaYEH+ujUOHz/6MwRlkLDkwDDNfAvO2qmF7BwERWLAlc3U8DY+O9cWfUa1dNu7pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BDzSXeDL8qMiuSqpUfYCVsx41GO1DLq/4HgeJx5ayFA=;
	b=bGS5YugiDpN+xkynkLQjJD5WyOydYFNXKq9ChalfZ98uW334uK4kFUwDphmSqPO/er0H
	 /sq2m673zGdmvHiBzitY7nLon7k6YCaxj8sQ40TEIWLQYpXpV75Hkrm9QTN1BeUw4zErL
	 tk0yYRFKUiM1PkkFDGJbHjgye1d3OAp9PiBSP2ZAdMwn0yRB5h/hbyn7WkEKtOa/V9G2c
	 JdDTu/q9wwN5pGozD2+BQkdsY3NI/CoyV6ZrlWhKwFJBvFwePYs7AxyGhtT43W3e89DYM
	 ARxHI7MuKbJi7v89v4W/kHjMKIZrwkDEmVEzN0vr9WevwSc8vRac/xrlFlBXwqgGP6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VCrTjkVr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A175606A698
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A175606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VCrTjkVr
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55be673e029so23051cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:40:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797007219; cv=none;
        d=google.com; s=arc-20260327;
        b=l/9AuSzmHpJg/gGJda0+I9GllymLIfmIH8mIGrU0jzEpoj2bXgC2BxSwyOhNxe8DgT
         t5rL21JRPOpvyRHhSQC4SwZ/Xq9KFrggx99g1eArjoetxsETzZSnHpMdGzeolq8huppe
         LQIUtZn6FXCoBB9OPI7PmrJaH9r0wEyjQ1DfDjEKtsp5X4DHAF9UmFmxWIQ51fidPNiI
         FHHLhqHEMc/2TRHdJ+L4HUS32eLlRU8+uRKp+4/ZUtPLUljEWGKfQ6TOgmE/kvuKypzr
         5kxUl6zhSHa43YTH03umMcoP5EZialUULDb+g50DPAGrXQRBqQjf221cvDxRuThHnxjy
         MJ3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BDzSXeDL8qMiuSqpUfYCVsx41GO1DLq/4HgeJx5ayFA=;
        fh=TKJcmXpiyJ0Hl4GUf49JhZ1zIcA8/7xTAaDcETDGWlU=;
        b=EAZlZ5Wq6A9X6WgoO33FLCj0sFg3oqLKGjiQzfUF5xACM2VOLJDnzwY8mPWDymP94w
         RjfCFSGRwBRPobRyC1uQ0jhoMrNJgIrnFqYkyHclV70ehc1Pl+vzMqQUkwmrHN/FjroP
         HaLZKwuOicGHetRlOdHnSsrrJmi5ZjKEOznZpglfTMw1Kho74gSRDJD02ghoGeNkuoFj
         gir4Bamwpnm1HqCg5+RgTtJ7cJlMq3nOORDyN4SAbVHr0HQ63D/bbQX1ZhtCZRw4r4do
         WuH9j1/LC9S932qw8ScXr0AKjyWSXiJ3WDZHnsra6WAcvhkmhtfAQaNf8Mt2e4VKIBA8
         upWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797007219; x=1797612019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BDzSXeDL8qMiuSqpUfYCVsx41GO1DLq/4HgeJx5ayFA=;
        b=VCrTjkVrUUSohEEQsYgwCoBDxJ+/RgHyZiNC3R6FmqF9Q/NpC4YS9RfCnJ7vhgYuUb
         oa+HOL5TeR5BG3y0FOmRmHRja9ppTjKsGocfiqir5NuqzBsapNk6Awn0zdvzQHZTCTom
         LE0d/BKLPtxY1A2n5dS1JvdL05Kn2DwW3LMnC1gAGJm24pd/3WrUFqFzqoBmH0tcS9Nw
         Yd7yM4wEBStXKRw/UQf1nbxSwKVqMOCC8GV32Td/M0U63a6ab0MbYMbFGnZ0mB+DPcX9
         9edFw7QEXuFzFEWTWlC7L71voYtH4Z5gRnhSCfoPY23ZHf2lLTfUHx9EPsBTrMEYO8Jd
         sVtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007219; x=1797612019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDzSXeDL8qMiuSqpUfYCVsx41GO1DLq/4HgeJx5ayFA=;
        b=JecedSLCRrLPcfTFU+WOitwQVJr+/iVxtNPopy2Z0T6kDbjnkzQqSMKy8Lpep0rZpW
         TNyj0b5ILagtjX4xO70iuPuumhj53OTPE34pGZprDj61WXAyfxnl8PhyWvjpYtYDtkJj
         3gHruhHz20UaWiMwyFPMYvGhEbSpciq2yRJQ+nfKqiv0JMS6Zn1KpNStDRrhZJM8XsyP
         RE6OvcAfOHMJ/ePuRns0Q9dhjgaqlmiJDsm6j0epzTBFadxTG8byzxhlLRlUADtuNfvM
         sW+/L/0KPqHAxctYGkfy7/TJFDxbCIjeNxI6JEtUInlih8jvI3yq2zotTOzIrhGFWVsF
         OTjQ==
X-Forwarded-Encrypted: i=1; AL+hErF0eaLv4uYxttVQGLzMlpvuu9psKBiCQNQDgCj7dbXMgFOPAsiXUuFVLNuE4INRVkycXEg40VImPbqk668=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QGsTc1eOwxtx7m412gSh42YC7w2XFk5GQd+/cVUHvulCjfPRB
	hLHLdfTKrwiGGym1DNhFIz7TMDtMJ4zrp2HPkJ1TJi/3kKqGpi+ecH1UYbkeSloUJknVT20q/BZ
	YYfOFSjL3Y539NPBxoYBFcaVMGWJSXzJye18MDgRF
X-Gm-Gg: AZFdTZdtdgpKcHX29eKymPXq2M1BoBVl83KYePKvOY2iS2UOBNdqmVIYouQD/7zH3T9
	Hb3Ku64PD84NelpMVYrs8qDjg4qey6mOEKOE6uDRgTKW48HRWA+2Wc+cvGCcs81QPGY+y/QJrUL
	9AoV5pLZLZz4K90NoKKktXuQGtKw5RhCqsk7YHGdvDNwU9vls39WGJ83R/mIlN/mNgWlkTLTzFv
	GuabM0IkhGeMeZQpE13rD+8wPeh1VNCKX0N9rmvmFS8L9RELXJ0ykkUx7l/7igJctYL1o1jkaS+
	nVzkrHd6QskvtLhIEeW1xfZRN8e1RcAspEUTSOgGxdfCEGBtXXzsrS/KR6DHSq/dafbNXyJukbk
	6KOy9w5IqJOlspIigYYCg2GeM4amKjccLbgNtbs27F/1h7Z+yPdbkfUMSTmO6DQ+uRWkx8ItSa7
	5wYOAyMkYOiaE=
X-Received: by 2002:a05:622a:aa49:10b0:55e:3713:54d7 with SMTP id
 d75a77b69052e-55e9f1b1e5fmr5827871cf.29.1797007218408; Fri, 11 Dec 2026
 08:40:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211022943.4144106-1-irogers@google.com> <20261211022943.4144106-3-irogers@google.com>
 <039d27d9-4385-43eb-ae07-3e903770b198@linaro.org>
In-Reply-To: <039d27d9-4385-43eb-ae07-3e903770b198@linaro.org>
From: Ian Rogers <irogers@google.com>
Date: Fri, 11 Dec 2026 08:40:06 -0800
X-Gm-Features: Aa3M54pYEKDhr2gk2yMSqwSvnzvDFsYg9-Ki3efyMB1ik5iSyH54YFC8EfoUrgs
Message-ID: <CAP-5=fUSb+z0m3_OYt=1GfeiYOo6+Q7J-K5RgcsxnuxGd7Nn9w@mail.gmail.com>
Subject: Re: [PATCH v4 02/11] perf pmu-events: Ignore backup and non-event
 JSON files in metric.py
To: James Clark <james.clark@linaro.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:07=E2=80=AFAM James Clark <james.clark@linaro.org=
> wrote:
>
>
>
> On 11/12/2026 02:29, Ian Rogers wrote:
> > LoadEvents() in metric.py scans model directories and their parent
> > architecture tree for any filename ending in ".json". Editor lockfiles
> > and backup files ending in ".json", such as Emacs dangling symlinks
> > (".#cache.json"), hidden files (".cache.json"), multi-dot backups
> > ("cache.bak.json"), or git mergetool backups ("cache_BACKUP_*.json"),
> > can crash LoadEvents() with FileNotFoundError or pollute the loaded
> > event set. Likewise, metricgroups.json files contain JSON objects
> > rather than event arrays, and leftover generated files
> > (extra-metrics.json, extra-metricgroups.json, legacy-cache.json) do not
> > define raw PMU events.
> >
> > Add reusable IsValidDirName() and IsValidJsonFilename() helpers along
> > with _iter_event_dicts() to filter filenames, check os.path.isfile()
> > before opening, verify parsed JSON is a list of dicts before reading
> > event keys, and prune empty or dotted/hidden subdirectories during
> > os.walk().
> >
> > Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify and a=
llow fallbacks")
> > Fixes: e205952db771 ("perf jevents: Validate that all names given an Ev=
ent")
> > Signed-off-by: Ian Rogers <irogers@google.com>
> > ---
> >   tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++---------=
-
> >   1 file changed, 74 insertions(+), 31 deletions(-)
> >
> > diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/me=
tric.py
> > index 5a8418347fcb..c62d0f10948f 100644
> > --- a/tools/perf/pmu-events/metric.py
> > +++ b/tools/perf/pmu-events/metric.py
> > @@ -6,13 +6,70 @@ import json
> >   import os
> >   import re
> >   from enum import Enum
> > -from typing import Dict, List, Optional, Sequence, Set, Tuple, Union
> > +from typing import Any, Dict, Iterator, List, Optional, Sequence, Set,=
 Tuple, Union
> >
> >   all_pmus: Set[str] =3D set()
> >   all_events: Set[str] =3D set()
> >   experimental_events: Set[str] =3D set()
> >   all_events_all_models: Set[str] =3D set()
> >
> > +# Generated JSON filenames written into the output tree rather than ch=
ecked in.
> > +GENERATED_JSON_NAMES =3D frozenset({
> > +    'legacy-cache.json',
> > +    'extra-metrics.json',
> > +    'extra-metricgroups.json',
> > +})
> > +
> > +# Backup files created by git mergetool end in .json and would otherwi=
se look
> > +# like valid topic tables.
> > +_MERGETOOL_BACKUP_RE =3D re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d=
+\.json$')
>
> This is probably ok, but does seem slightly fragile and potentially
> incomplete. Could we not use git to report if the json folder tree is
> dirty? As far as I know we already pretty much require git as part of
> the build.
>
> Practically, I'm sure someone won't add any real metrics like
> "_BASE1...json", but at the same time other things like shell test
> discovery is vulnerable to the same problem, so fixing it here with a
> hard coded list doesn't feel right.

Good point =E2=80=94 a hardcoded pattern can't catch every possible stray f=
ile.
Two constraints keep us from relying purely on git:

1. Tarball/distro builds (including `make tarpkg`) and standalone runs
   like `tests/shell/jevents_bad_key.sh` don't have a `.git` directory
   (similar to how `util/PERF-VERSION-GEN` falls back when `.git` isn't
   present).
2. Filtering strictly to tracked files (`git ls-files`) would silently
   skip a newly added untracked `.json` file while developing new PMU
   events before `git add`, and we still need the structural/generated
   checks (`os.path.isfile()`, `isinstance(data, list)`, dotfiles, and
   `GENERATED_JSON_NAMES` for old->new in-tree bisects).

How about a compromise: when inside a git worktree, have `jevents.py`
check `git ls-files --others --exclude-standard` under the arch
directory (only when `pmu-events.c` is actually regenerated, so zero
overhead on incremental builds) and emit a warning if untracked files
are present, while keeping the filename check as the fallback for
non-git builds / dangling lockfiles / bisect leftovers? Or if you and
Namhyung prefer keeping v4 as-is (or dropping `_MERGETOOL_BACKUP_RE`
and relying on the git warning), I'm happy to go either way.

Thanks,
Ian

> > +
> > +
> > +def IsValidDirName(name: str) -> bool:
> > +  """Return True if a directory under arch/ should be traversed."""
> > +  return bool(name) and '.' not in name
> > +
> > +
> > +def IsValidJsonFilename(name: str, skip_generated: bool =3D False) -> =
bool:
> > +  """Return True if filename looks like a PMU event/metric JSON table.
> > +
> > +  Skips hidden dotfiles (including Emacs '.#*' lockfiles), multi-dot b=
ackup
> > +  copies (e.g. 'cache.bak.json', 'cache.orig.json'), git mergetool bac=
kups,
> > +  and optionally generated filenames when scanning checked-in sources.
> > +  """
> > +  if name.startswith('.') or not name.endswith('.json'):
> > +    return False
> > +  if name.count('.') !=3D 1 or _MERGETOOL_BACKUP_RE.search(name):
> > +    return False
> > +  if skip_generated and name in GENERATED_JSON_NAMES:
> > +    return False
> > +  return True
> > +
> > +
> > +def _is_valid_event_json(filename: str) -> bool:
> > +  """Return True if filename is a checked-in PMU event JSON table."""
> > +  return (IsValidJsonFilename(filename, skip_generated=3DTrue) and
> > +          not filename.endswith('metricgroups.json'))
> > +
> > +
> > +def _iter_event_dicts(directory: str, filename: str) -> Iterator[Dict[=
str, Any]]:
> > +  """Yield event dicts from a valid checked-in event JSON file."""
> > +  path =3D os.path.join(directory, filename)
> > +  if not (_is_valid_event_json(filename) and os.path.isfile(path)):
> > +    return
> > +  try:
> > +    with open(path, encoding=3D"utf-8") as f:
> > +      data =3D json.load(f)
> > +  except json.decoder.JSONDecodeError:
> > +    # Ignore partially written JSON files if present.
> > +    return
> > +  if not isinstance(data, list):
> > +    return
> > +  for x in data:
> > +    if isinstance(x, dict):
> > +      yield x
> > +
> > +
> >   def LoadEvents(directory: str) -> None:
> >     """Populate a global set of all known events for the purpose of val=
idating Event names"""
> >     global all_events
> > @@ -25,38 +82,24 @@ def LoadEvents(directory: str) -> None:
> >         "instructions",
> >     }
> >     for file in os.listdir(os.fsencode(directory)):
> > -    filename =3D os.fsdecode(file)
> > -    if filename.endswith(".json"):
> > -      try:
> > -        with open(f"{directory}/{filename}", encoding=3D"utf-8") as f:
> > -          for x in json.load(f):
> > -            if "Unit" in x:
> > -              all_pmus.add(x["Unit"])
> > -            if "EventName" in x:
> > -              all_events.add(x["EventName"])
> > -              if "Experimental" in x and x["Experimental"] =3D=3D "1":
> > -                experimental_events.add(x["EventName"])
> > -            elif "ArchStdEvent" in x:
> > -              all_events.add(x["ArchStdEvent"])
> > -      except json.decoder.JSONDecodeError:
> > -        # The generated directory may be the same as the input, which
> > -        # causes partial json files. Ignore errors.
> > -        pass
> > +    for x in _iter_event_dicts(directory, os.fsdecode(file)):
> > +      if "Unit" in x:
> > +        all_pmus.add(x["Unit"])
> > +      if "EventName" in x:
> > +        all_events.add(x["EventName"])
> > +        if "Experimental" in x and x["Experimental"] =3D=3D "1":
> > +          experimental_events.add(x["EventName"])
> > +      elif "ArchStdEvent" in x:
> > +        all_events.add(x["ArchStdEvent"])
> >     all_events_all_models =3D all_events.copy()
> > -  for root, _, files in os.walk(directory + ".."):
> > +  for root, dirs, files in os.walk(directory + ".."):
> > +    dirs[:] =3D [d for d in dirs if IsValidDirName(d)]
> >       for filename in files:
> > -      if filename.endswith(".json"):
> > -        try:
> > -          with open(f"{root}/{filename}", encoding=3D"utf-8") as f:
> > -            for x in json.load(f):
> > -              if "EventName" in x:
> > -                all_events_all_models.add(x["EventName"])
> > -              elif "ArchStdEvent" in x:
> > -                all_events_all_models.add(x["ArchStdEvent"])
> > -        except json.decoder.JSONDecodeError:
> > -          # The generated directory may be the same as the input, whic=
h
> > -          # causes partial json files. Ignore errors.
> > -          pass
> > +      for x in _iter_event_dicts(root, filename):
> > +        if "EventName" in x:
> > +          all_events_all_models.add(x["EventName"])
> > +        elif "ArchStdEvent" in x:
> > +          all_events_all_models.add(x["ArchStdEvent"])
> >
> >
> >   def CheckPmu(name: str) -> bool:
>
