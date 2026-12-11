Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016364;
	b=mGtGvqRNANpTmcSI4+sb986WI9qHwUq2lvcnWLXvlqlRMCZ3olVS/IjKgUQuK1EvTP7n
	 n18holbOtaYLaEJT8sIH3CZjOoxOc3a+NOJvvBqv9lAGAfU1NA7Lirmhv3zJKM5psr1uW
	 6ycVK+UO4KkQxwQlHyQIeKyzv+JgQALKPR7JJC3DFtUHwPNrS1DvRBbBRNAzYTeMljHvC
	 OOOtqimbiFyzLVPmw5W4EkkfT/yX/XbcWRoau9GdksEId+gHaafflQSqjqmdnyktE5pLw
	 o+lKiKt29Q4VOEi3os6zZao7C6S07Bizb+y1F0eyKEQk6NrYEVdllZ80vzX45c506rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RPj7TvzOnqkc1juXfTxiC/kjxufVZz9gQobhfFx4RiY=;
	b=T8QeM7RF2PFeH+XxJYjX0QYVX/5rLcXTLHm2Keqor3N5illVW9NnBQ8c8I5at8oVo9s1
	 uT/ApVGyCSHiPJKgM9YDaGETMZCYAWKLPaxnr46b/xjIZ8AlaoH2og+m1rx6tgZWiz6tB
	 y/NoWC1VpOVRipn3HCYDRi39ivPQQNGtnkVipOyZuJ+yrXbzyEKvPQwVbLsRs6XAFzDH/
	 0nsGr6QJ5Bjs9yXXIUUD5Dp5Q0st+mH3ZgF7Q0jyrQND1XJ8qTYKAQU/xWGn7EZbfwIUz
	 cGC7OhuFJdoYRGCpnouJ7VnQBHhAvqYIxLVo91qkyAOvF7TPjX8E9sX4p704cmO+hqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EsDjZjpv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFE0606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CFE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EsDjZjpv
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-54492d8a988so63491cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:12:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797016363; cv=none;
        d=google.com; s=arc-20260327;
        b=bb7733IMpyvsK/OqwESg/hcJEw89nLKqGshYaCsAdaWp3/eZT2Cus4nCP0haDyAMqn
         6plFsRr8YMc9LsLfsMg6gOP04isVMfeIbCsA6QYVKCUE+4PJMxeZwTQPrw4iChOqJXvh
         a/VHXKMnSJ0ZNG+SloJjm/eP8UsIjJv9mK+9bnZ/A2NdpumB3vlxwKWKUlfbUbdWnKS1
         lnksbvgii2MAdpbaMhVsWbwXvggN8Yh9IUlj1BPwuh5JNfILmrJDN3vEQqfDey3ATXgI
         L5HGGge4Q+h0CVYy55jExY57xoIXxOsv5wVfworOZ9C/n8+ELL0YMenTDkPSH05XUFhl
         xqPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RPj7TvzOnqkc1juXfTxiC/kjxufVZz9gQobhfFx4RiY=;
        fh=CyAR8+RzLTWo9/HoJREjBsOZHSvNCgEwqaCr00AcuEQ=;
        b=m9vfDlEuKKCxoinLq6uCya0exP5YWkntXu2x5Am1V9/TTYkQmr4e4LlOKpnEFOgL0E
         VYVCxRhsDp6jyCayYX4XMIN8MhwwuBNaLXylkJMQJP509DnrtPlc4uJpEwCAXDWC0AP5
         AL3qWWKYxhw5Tg3W1CMlzc9VcTTWKv35OQQxb7yE/gdx2I4wK2+3sYv9PKVyiVs20fnL
         gxIwt01BQ5blFBqdM5B12wE4NIjAJL4R3mdIb/Nc73UBnQqyno9IYQSBegqn0FRplBrA
         5xyI4Cyk0P1ZFJz/RMsf4HHA6oT6IjB7SGWHu1EZIFDWEGf9Dvb5lySN7LtFLf21E2om
         pxVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016363; x=1797621163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RPj7TvzOnqkc1juXfTxiC/kjxufVZz9gQobhfFx4RiY=;
        b=EsDjZjpvCRQOCFAhoOkYKDQC/qxz/X7/MazraCNCufRV0nkJt4hgTEN8NHF6uTkppR
         s+U9Iy2S5EGccL6n+1PckRBDRvBmtbRqOq4RxXBz5WyrY/7tcHshKrVpjl1JiZNBN/eO
         X5d86oc1TKewRewXOTZocr8J3HRfb6ac0w/oQnZKFJvFe15/1g0ZvrJcOICl/rGvIE/9
         L/2DkEgdNIHD64b2pdx2G9gBj7pGbdy4lngqeHSzV3XyI3Yqki8AjXVhJK7O1mF4sjgk
         vNaX6oz1clr3XF82NZmemv0VyIJQOHwDZ5UkwGid3aHoux6UyZ1Cfl9OSztZMtHGHkpz
         k2aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016363; x=1797621163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RPj7TvzOnqkc1juXfTxiC/kjxufVZz9gQobhfFx4RiY=;
        b=g2r82dotH4OvF0cqFQMY6W0z6yDzV7mOLjbq1DK4218PSghNR5288MdxXa5SrczPkG
         7qkbRCdRrjcEQuD9M1D6bYZX9W8mA9hHVbmzy8JgxWKmuUmWQsquMRhLYq4YuJPxYeYq
         sX6uQ92ixfaetftcS04mElgp1xd2OpbMAL/1QV6y1rxm9D1MLRzQe5LBnlKz5jQRvjTh
         DBpIm9Jd0zWiSQ3BUpdantbNv8s06neKd6Jl0ncndoimKIoSYBmL+pwukr4655ZbJxuh
         WTYni5Rop8GTSbx9AmeWeGYueBIqAMUwiONHXoCYmkhflnIGOKj68LL9N8EI2jD39FC/
         AdEA==
X-Forwarded-Encrypted: i=1; AL+hErHhHThc18DdZ5k1fMQN/kvhnf7hN5ze0HfGYZxk37RudwZkWTZisKh/q51MzWFeJm6FWyBJhjkI/EBWBQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z863/WT+g7dQpeqoFlXUnTHgY9XZhYvFEnChCj2rV9TlV0vG/L+
	rcam17b1oTaoLOVTyoIdm70GynCwtzbog1TrhxWzlrJX+i/YQ9PgE+mwnGAGJBSidXeY18opc2f
	06ExsED10TeKTCzmUVo0MWOkpelozT1oQmZtQNwcKXaLu7f93fkk3uqHd
X-Gm-Gg: AZFdTZdfamGN94N+OLBkUJJDH2Ml1B3hIUrW7k2ag/nSyIGKEmBdnUXXlHXSHyUtLxz
	N2vmHwY86r8LzTvgL5PGE4uSlhUYm2GnxCWulz7bV3m96oVK9vWACVV2d5n/nCZIM8wLOOj5XW8
	Osgh9ocEkJHBu3hcinoK+zlu/Vf5dNEBMxN7aXJSj3CVdiZcDFrT8SaNqza002pC0+NxQYZxUb7
	O1ezHfzaNis5MliT1XcnzXl0DbN/CaP7GFTCKk1F6/DTeIR2BvG+/H2PoZiOvLlVhB8fFO680on
	Rq7cjfZ4Q/vfQqdDRsrg+/k9lANo8SM9py3GqScDh1UtFkNYDYNRbhVoqZihJ0mAFQPbAzccbGQ
	pmOEK7OHm921oRERjsTGQL1UNdbYrE+E/vhzEHNINpmhwztWqvs4ptTQtK2B/OfXjVOZi/WXZMW
	7bLYKoPU7XQ64=
X-Received: by 2002:a05:622a:aa0d:20b0:531:282:6560 with SMTP id
 d75a77b69052e-55ea6c539c9mr800981cf.15.1797016362404; Fri, 11 Dec 2026
 11:12:42 -0800 (PST)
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
 <039d27d9-4385-43eb-ae07-3e903770b198@linaro.org> <CAP-5=fUSb+z0m3_OYt=1GfeiYOo6+Q7J-K5RgcsxnuxGd7Nn9w@mail.gmail.com>
 <38653315-6ee5-4737-95a7-c89722dac5f1@linaro.org> <CAP-5=fVFFJdb2wcmgQzwAbigE1D71xOf67sJjYc6Nthawk5_JQ@mail.gmail.com>
 <axxCjPTuwT8F7Cee@google.com>
In-Reply-To: <axxCjPTuwT8F7Cee@google.com>
From: Ian Rogers <irogers@google.com>
Date: Fri, 11 Dec 2026 11:12:29 -0800
X-Gm-Features: Aa3M54pn_UK1iLoCjypnw1YaBciQorfPtKqIBPuco_f3HXCmV2EuyNh2jytw1pw
Message-ID: <CAP-5=fXdMQz3vC90YRMhQDQLCTHbPY+GEzpHFDnarFs2T6r=mA@mail.gmail.com>
Subject: Re: [PATCH v4 02/11] perf pmu-events: Ignore backup and non-event
 JSON files in metric.py
To: Namhyung Kim <namhyung@kernel.org>
Cc: James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:35=E2=80=AFAM Namhyung Kim <namhyung@kernel.org>=
 wrote:
>
> Hello,
>
> On Fri, Dec 11, 2026 at 09:44:54AM -0800, Ian Rogers wrote:
> > On Fri, Dec 11, 2026 at 9:35=E2=80=AFAM James Clark <james.clark@linaro=
.org> wrote:
> > >
> > > On 11/12/2026 16:40, Ian Rogers wrote:
> > > > On Fri, Dec 11, 2026 at 7:07=E2=80=AFAM James Clark <james.clark@li=
naro.org> wrote:
> > > >>
> > > >> On 11/12/2026 02:29, Ian Rogers wrote:
> > > >>> LoadEvents() in metric.py scans model directories and their paren=
t
> > > >>> architecture tree for any filename ending in ".json". Editor lock=
files
> > > >>> and backup files ending in ".json", such as Emacs dangling symlin=
ks
> > > >>> (".#cache.json"), hidden files (".cache.json"), multi-dot backups
> > > >>> ("cache.bak.json"), or git mergetool backups ("cache_BACKUP_*.jso=
n"),
> > > >>> can crash LoadEvents() with FileNotFoundError or pollute the load=
ed
> > > >>> event set. Likewise, metricgroups.json files contain JSON objects
> > > >>> rather than event arrays, and leftover generated files
> > > >>> (extra-metrics.json, extra-metricgroups.json, legacy-cache.json) =
do not
> > > >>> define raw PMU events.
> > > >>>
> > > >>> Add reusable IsValidDirName() and IsValidJsonFilename() helpers a=
long
> > > >>> with _iter_event_dicts() to filter filenames, check os.path.isfil=
e()
> > > >>> before opening, verify parsed JSON is a list of dicts before read=
ing
> > > >>> event keys, and prune empty or dotted/hidden subdirectories durin=
g
> > > >>> os.walk().
> > > >>>
> > > >>> Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify=
 and allow fallbacks")
> > > >>> Fixes: e205952db771 ("perf jevents: Validate that all names given=
 an Event")
> > > >>> Signed-off-by: Ian Rogers <irogers@google.com>
> > > >>> ---
> > > >>>    tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++--=
--------
> > > >>>    1 file changed, 74 insertions(+), 31 deletions(-)
> > > >>>
> > > >>> diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-eve=
nts/metric.py
> > > >>> index 5a8418347fcb..c62d0f10948f 100644
> > > >>> --- a/tools/perf/pmu-events/metric.py
> > > >>> +++ b/tools/perf/pmu-events/metric.py
> > > >>> @@ -6,13 +6,70 @@ import json
> > > >>>    import os
> > > >>>    import re
> > > >>>    from enum import Enum
> > > >>> -from typing import Dict, List, Optional, Sequence, Set, Tuple, U=
nion
> > > >>> +from typing import Any, Dict, Iterator, List, Optional, Sequence=
, Set, Tuple, Union
> > > >>>
> > > >>>    all_pmus: Set[str] =3D set()
> > > >>>    all_events: Set[str] =3D set()
> > > >>>    experimental_events: Set[str] =3D set()
> > > >>>    all_events_all_models: Set[str] =3D set()
> > > >>>
> > > >>> +# Generated JSON filenames written into the output tree rather t=
han checked in.
> > > >>> +GENERATED_JSON_NAMES =3D frozenset({
> > > >>> +    'legacy-cache.json',
> > > >>> +    'extra-metrics.json',
> > > >>> +    'extra-metricgroups.json',
> > > >>> +})
> > > >>> +
> > > >>> +# Backup files created by git mergetool end in .json and would o=
therwise look
> > > >>> +# like valid topic tables.
> > > >>> +_MERGETOOL_BACKUP_RE =3D re.compile(r'_(?:BACKUP|BASE|LOCAL|REMO=
TE)_\d+\.json$')
> > > >>
> > > >> This is probably ok, but does seem slightly fragile and potentiall=
y
> > > >> incomplete. Could we not use git to report if the json folder tree=
 is
> > > >> dirty? As far as I know we already pretty much require git as part=
 of
> > > >> the build.
> > > >>
> > > >> Practically, I'm sure someone won't add any real metrics like
> > > >> "_BASE1...json", but at the same time other things like shell test
> > > >> discovery is vulnerable to the same problem, so fixing it here wit=
h a
> > > >> hard coded list doesn't feel right.
> > > >
> > > > Good point =E2=80=94 a hardcoded pattern can't catch every possible=
 stray file.
> > > > Two constraints keep us from relying purely on git:
> > > >
> > > > 1. Tarball/distro builds (including `make tarpkg`) and standalone r=
uns
> > > >     like `tests/shell/jevents_bad_key.sh` don't have a `.git` direc=
tory
> > > >     (similar to how `util/PERF-VERSION-GEN` falls back when `.git` =
isn't
> > > >     present).
> > >
> > > Isn't it ok to do a bad build in a tarball build where someone has a
> > > dirty checkout? Seems like an unlikely scenario. I imagine files drop=
ped
> > > in the tree would be mostly from development which implies presence o=
f
> > > git. It doesn't have to be perfect.
> > >
> > > > 2. Filtering strictly to tracked files (`git ls-files`) would silen=
tly
> > > >     skip a newly added untracked `.json` file while developing new =
PMU
> > > >     events before `git add`, and we still need the structural/gener=
ated
> > > >     checks (`os.path.isfile()`, `isinstance(data, list)`, dotfiles,=
 and
> > > >     `GENERATED_JSON_NAMES` for old->new in-tree bisects).
> > >
> > > Yeah that could be annoying, I didn't think of that.
> > >
> > > I don't know how obvious it would be if we added something like a rea=
dme
> > > in the json root to say "Only checked in files are considered for the
> > > build"? It's not such a different requirement than for source files, =
for
> > > those only ones manually added to the Makefiles are actually compiled=
. I
> > > suppose the nuclear option is to have a hardcoded list of json files =
in
> > > a Makefile that's passed to the generator script? That would match th=
e C
> > > build rules, and could be less annoying than some of the obvious
> > > problems we've had with json file discovery. I don't think agents wou=
ld
> > > have an issue with keeping it up to date. And that also solves a lot =
of
> > > stale build issues when there are deleted files, because you have to
> > > explicitly remove them from the list.
> > >
> > > >
> > > > How about a compromise: when inside a git worktree, have `jevents.p=
y`
> > > > check `git ls-files --others --exclude-standard` under the arch
> > > > directory (only when `pmu-events.c` is actually regenerated, so zer=
o
> > > > overhead on incremental builds) and emit a warning if untracked fil=
es
> > > > are present, while keeping the filename check as the fallback for
> > > > non-git builds / dangling lockfiles / bisect leftovers? Or if you a=
nd
> > > > Namhyung prefer keeping v4 as-is (or dropping `_MERGETOOL_BACKUP_RE=
`
> > > > and relying on the git warning), I'm happy to go either way.
> > >
> > > I would say a warning for git worktrees and no fallback at all for
> > > non-git. I'd prefer simplicity over other things like speed and
> > > completeness, but I'm also not that set on anything in particular.
> >
> > Thanks for the review and the Reviewed-by! That makes a lot of sense -
> > simplifying this is definitely better.
> >
> > For v5 I'll drop the backup-filename regex (`_MERGETOOL_BACKUP_RE`) and
> > multi-dot backup heuristics from `metric.py` and `pmu-events/Build`,
> > keeping only the minimal structural/bisect checks (dotfiles,
> > `os.path.isfile()`, `isinstance(data, list)`, `metricgroups.json`, and
> > `GENERATED_JSON_NAMES` so old->new in-tree bisects without `make clean`
> > keep working), and add a simple git worktree warning in `jevents.py`
> > when untracked JSON/CSV files are present under `pmu-events/arch/` (wit=
h
> > no fallback outside git).
> >
> > An explicit Makefile list of JSONs is an interesting thought too, thoug=
h
> > with ~1,015 files and the write-if-changed source manifest in patch 5
> > already handling deleted files, keeping discovery + the git warning
> > avoids extra churn here.
> >
> > I'll carry your Reviewed-by on the unchanged patches in v5 and let you
> > take a quick look at the simplified patches (2, 3, 5) once posted.
>
> Actually I've added this (v4) to the tmp branch.  It'd be easier if I
> merge it with James' tag and follow up separately.

Thanks James and Namhyung! I'll prepare the follow up.

Ian

> Thanks,
> Namhyung
>
