Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797039220;
	b=ChPod29qjKP2faf30lzZVDuQyrdjUBJ+sTEKYsH3ILX3gGdFlALXodu/bAyhIXa/u1ZQ
	 VKtXBvdotULIK1xSeaAAqAqUVlnSfpbFNP3coA28DD3tMur5I5LSINN4OX+CUfcmwa/4v
	 sqeFnQIAzSMoNA7hC4+MNf3askygYhUtmgjXKJp2JcklCYwr3OZ0N/l8744KWEG08y9NQ
	 Xa5/IsHMEF5H3gO2nsJUgrhX5jOCX8wPwc8VbKum4F2EK/Na4FhAkzCde+RNQkhnDYgRq
	 5S1Nen/t070uIyqtxm4fKXer1NdlrokA+uLoHD7fsDPbdIIukSIkJEmfcNYdLX+kJdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YqVqaBx0YyP6ZJcVS6Dhc6XOLuMRmKJhak3tCnODbus=;
	b=5WjtRefqzK2F2UZ4wXRf6J3wGDQjImwBgY9J2MW6knvYH+D67g3UBXxk7wy4BDJcD8r4
	 YI9cnhe4WKqH+qJ1tSF9GSiczo5oOfgUUkoujkUjJrYaal2Y0D+IgApvU35usBw5J390G
	 BnVfRQQe/2iuF2fVlOdHtQ4WWrof8d57ca4qRDXAOZj5WGt3ecJGaXmjN0kxf+mp3kk5b
	 VVNvis7NcKobjF2DSTe1mE7bl4paPfZCoZC7b92m1OAL1PAfbMaM6I1TlgaGl9BQXbpIN
	 UFdj+2owWtFdAZ1GHqvEfwBi4RTGrcjQLs/84Zh+uugjJG/MS9Q+vmzLCgV37f7rCuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FMa8f9PH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE58606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FMa8f9PH
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c390766295so1203e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:33:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797039218; cv=none;
        d=google.com; s=arc-20260327;
        b=NUYvPPOmlVk7Lapy3TDpxJ+wPbPAFkTLaOlawDPGmMBm5ghragZ0NovWAFluCzvIAN
         JfrIxGLAdErO/3APfgURaIyirbYl3dcjI+zBm/0qArKKGL0tKPXmef1mB+TtUhG6ZoGp
         atxMjm/I7tudaQ8HqCSKRrU/bwggrTj57dMksIe8htKrK82u5YWWvGuI5R3hfXWQODmM
         IT6QTtPy5dipYSU1IoqmF4rbK67jlT6Hj6pe13JbZsuNkh8/FGjeWPG3+3kUY5VgW8Gp
         wwWsf5oEZJ8uW8SndcsVVE4tLY/1MHoXfV0aOwUMIpPwGSiRMk0mJ0xbz90wspVGM9Nc
         o7lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YqVqaBx0YyP6ZJcVS6Dhc6XOLuMRmKJhak3tCnODbus=;
        fh=/dgG9wgf8tGzyocRg4O6CR5EGoEye5n8GaDJKcVgxKM=;
        b=A6vZb/bFDtn8KO2Td0g/ReLiYAeILnwyCGQ18AaeLtIpWXId2e/orv0p4Y0bLdsya6
         rXnXFP8RF3Ws96zA76Wj+6VT++CO7ujJ8ntbKtMFSMvF1mUfSKtc163OV06D/FZxP7cg
         FcQIiLxPs/oGcDXieyciIJRieCMtlTZ4fqjKqRAxfCx/HtYQRY+TJ6Tr9x0g8KwKBf1l
         XujuMAL//2jReNVHScdkDIAIZBVdtibfNIXXqmrOMtGutx/F8LfLduU4VBZClR3u6R42
         Zfyy2k1GEEQ0GFemnBuilJyHKD7wJaci5hy3lWHxksRD6/hUecxFHm9Wc4sY+S4FfeyL
         ZCVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797039218; x=1797644018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YqVqaBx0YyP6ZJcVS6Dhc6XOLuMRmKJhak3tCnODbus=;
        b=FMa8f9PH33kn52izMLTzhx3ktoCdNm8IlkbHO6tVebl7dj/ygIx4zJfJwX0upKXNkY
         n4tXSRRwUupG/wuj1W9gVnb1O/xg2peFtw+UCgBpJ7+9hlBgtuywLXzUi8yUX/IeEc6n
         pcrSdbDbZo3pgOrFH2MaehC2cksP3MFXRwbnIx7m593cJMiY6OgVDaM3x6jH25vuKEyK
         d+UuwvBsn+oeUYSRD4yLlTRO7ruvP0upRzL6+XXdkIqWhhFQpnz4lF1rC17xLHCD5rzT
         v3dkz1/gwnnrgwW0aT3iUML+F8bKve2e/LFdlrQRaQH58qUzXng6FZ73xrdhmhEmFlQ5
         3+Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797039218; x=1797644018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqVqaBx0YyP6ZJcVS6Dhc6XOLuMRmKJhak3tCnODbus=;
        b=IiAuMQIjjDeKfeYmlhA7WnN3dBeqZ1V/XJpZG93pg1FaLNOtxBV8bDt0v80UNcbDJ5
         6j/ZxE4yEGboXrNUbtIRcU7Ho0U/Enl6ppRvQPhG/LmZ/iuadc/eo1ERdGQpwAGCNdng
         YZeP2Cq3uOZeILTbC7nz2metkWrldF17IcApBpADShB5U2u1OBT2RG7aFGmY+xjl+sj0
         zaFeVwW3g+yN0SLJce6rJPhCo2I2poia1xpfI4pInApIKpKi1npUrvYnRBCmkQs/53jE
         14o+OXhfIAymk5qXzyk0neVnKTsYQFS3KckIDOAc1NOIz/Bh7pHW+5g0doq3TykbhPQv
         9WoA==
X-Forwarded-Encrypted: i=1; AL+hErFDPUERdwetMUw5zLdBPDR3ia84F42j+tTCogGVfCjrM3dQC7WVjB4lnuu7rFI8F1NYxiqdvhla6sqXW0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsW6hl2/DurNJZbEjTVsU9Rr/PYYmJ0+49sp6O80izoXu0n17i
	yAsTdGIqy06KfSg4YS/vMZ36DgVcOrxojtKYqK/KSlz0NpqufS1Q1VcNtwgnVnbz5t3ts537ORo
	2R+vS9GuCU8+ESnaL3iz8WqUhC8ntxXa1cF+AdSQz
X-Gm-Gg: AZFdTZfZgx/r1vkGmsOnfqfjv89Q6C4kzPjVnFmF6ue0MAdFk5fTthkLFzFr6nc5mUU
	2GoPeAs+akBmk0pfWkV0VVzinMosJDGKwsfxh/u9C7My04jZb4MYmbyuF+ae/f9XGLwUnh/bEln
	phfYqOo5SXVRUD2KrtA62r0V7dKOoRWk/Vyi6CEbkrIQRKln4tknTNLQzRVVfqmjoCQkq6qfWyf
	Lfqr4KhypChjpM+bpVQGcAuz5mInQJpqetmYXIxp4Wii1Npfb0NUBlZzdXXFnc/PvPb8Xt5J2Mm
	tD3aI9GleDxPrSd+lApcPdcYDEZFHsKMNQ73F9bKLTMNKEj50vI1q9mxmsbHbjMSMUmG8J9UHSJ
	Piab/3F2Fzz0gs5TEf2hb3SeeUb8BJSRbrNtaSaMkgLSfclBcg58vtUq8XJZ0DwPO1yI7uqlS9C
	kNRd1Sv13B58oBAVI=
X-Received: by 2002:a05:6512:1287:b0:5c3:a1da:7fbb with SMTP id
 2adb3069b0e04-5c511b6dca7mr81126e87.12.1797039217516; Fri, 11 Dec 2026
 17:33:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105165525.011876858@infradead.org> <20261105170157.765325702@infradead.org>
 <CABk29Nujsg7FNY4yJ3Yd0maT0GEtvxacUWvTDiT5HD=-YVqTvg@mail.gmail.com>
In-Reply-To: <CABk29Nujsg7FNY4yJ3Yd0maT0GEtvxacUWvTDiT5HD=-YVqTvg@mail.gmail.com>
From: Josh Don <joshdon@google.com>
Date: Fri, 11 Dec 2026 17:33:25 -0800
X-Gm-Features: Aa3M54oxnzZ4v7IDv_kufjCb3nNd9NL1NVvvh22KIGOrC3zo2EMOFR6ZxDucWa0
Message-ID: <CABk29Nu6YE-1ngRZMdAxP8M=Or_oKeQ5zqPPMPWTiqGeyJ=2PA@mail.gmail.com>
Subject: Re: [RFC][PATCH 3/3] sched/eevdf: Fix sched idle task group preemption
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@kernel.org, linux-kernel@vger.kernel.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, tj@kernel.org, jakub@okonski.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Peter,

On Mon, Nov 9, 2026 at 4:10=E2=80=AFPM Josh Don <joshdon@google.com> wrote:
>
> Hi Peter,
>
> On Thu, Nov 5, 2026 at 9:12=E2=80=AFAM Peter Zijlstra <peterz@infradead.o=
rg> wrote:
> >
> > From: Vincent Guittot <vincent.guittot@linaro.org>
> >
> > Even with flat hierarchy which puts all runnable tasks in the same cfs =
rq,
> > we need to parse the hierarchy to check for sched_idle task group.
> >
> > Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
> > Reported-by: Jakub Oko=C5=84ski <jakub@okonski.org>
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> > Link: https://lore.kernel.org/all/58dc8e8a-7260-43ce-aebb-8d9c29a6afc9@=
okonski.org/
> > Link: https://patch.msgid.link/20261019182622.1584454-1-vincent.guittot=
@linaro.org
> > ---
> >
> > Changes since v1:
> > - fix prototype and cleanup unsued variable
> >
> >  kernel/sched/fair.c |   87 +++++++++++++++++++++++++++++++++++++++++++=
+--------
> >  1 file changed, 74 insertions(+), 13 deletions(-)
[snip]
> I can think of two simple ways to fix that, either seems fine
> 1) use the existing se_is_idle() check for knowing when we can
> fast-path skip the whole find_matching_se() business, but when we do
> find the matching se, rather than use se_is_idle, use a more targeted
> helper that directly compares just those two entities without any of
> their ancestors (ie. for the task case just check if it has an idle
> policy, and for the group case, just check tg_is_idle())
> 2) once you find the matching se, just compare the ->idle values,
> since if one of them is bigger (by at most 1?), then that one must be
> the "idle" one relatively speaking. Handling the task vs group case
> here seems a bit messier compared to the first option, so my
> suggestion would be to go with the above

Coming back to this, maybe something like the following? This
implements by suggestion #1 above.

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9719d..d29b1451c23c9 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -433,6 +433,38 @@ static inline struct sched_entity
*parent_entity(const struct sched_entity *se)
        return se->parent;
 }

+static void
+find_matching_se(struct sched_entity **se, struct sched_entity **pse)
+{
+       int se_depth, pse_depth;
+
+       /*
+        * preemption test can be made between sibling entities who are in =
the
+        * same cfs_rq i.e who have a common parent. Walk up the hierarchy =
of
+        * both tasks until we find their ancestors who are siblings of com=
mon
+        * parent.
+        */
+
+       /* First walk up until both entities are at same depth */
+       se_depth =3D (*se)->depth;
+       pse_depth =3D (*pse)->depth;
+
+       while (se_depth > pse_depth) {
+               se_depth--;
+               *se =3D parent_entity(*se);
+       }
+
+       while (pse_depth > se_depth) {
+               pse_depth--;
+               *pse =3D parent_entity(*pse);
+       }
+
+       while (!is_same_group(*se, *pse)) {
+               *se =3D parent_entity(*se);
+               *pse =3D parent_entity(*pse);
+       }
+}
+
 static int tg_is_idle(struct task_group *tg)
 {
        return tg->idle > 0;
@@ -452,6 +484,13 @@ static int se_is_idle(struct sched_entity *se)
        return cfs_rq_is_idle(group_cfs_rq(se));
 }

+static int se_is_idle_local(struct sched_entity *se)
+{
+       if (entity_is_task(se))
+               return task_has_idle_policy(task_of(se));
+       return tg_is_idle(group_cfs_rq(se)->tg);
+}
+
 #else /* !CONFIG_FAIR_GROUP_SCHED: */

 #define for_each_sched_entity(se) \
@@ -478,6 +517,11 @@ static inline struct sched_entity
*parent_entity(struct sched_entity *se)
        return NULL;
 }

+static inline void
+find_matching_se(struct sched_entity **se, struct sched_entity **pse)
+{
+}
+
 static inline int tg_is_idle(struct task_group *tg)
 {
        return 0;
@@ -493,6 +537,11 @@ static int se_is_idle(struct sched_entity *se)
        return task_has_idle_policy(task_of(se));
 }

+static int se_is_idle_local(struct sched_entity *se)
+{
+       return task_has_idle_policy(task_of(se));
+}
+
 #endif /* !CONFIG_FAIR_GROUP_SCHED */

 static __always_inline
@@ -10127,7 +10176,40 @@ preempt_sync(struct rq *rq, int wake_flags,
 }

 /*
- * Preempt the current task with a newly woken task if needed:
+ * Preempt an idle entity in favor of a non-idle entity (and don't preempt
+ * in the inverse case).
+ */
+static inline enum preempt_wakeup_action
+wakeup_preempt_sched_idle(struct sched_entity *cse, struct sched_entity *p=
se)
+{
+       int cse_is_idle, pse_is_idle;
+
+       cse_is_idle =3D se_is_idle(cse);
+       pse_is_idle =3D se_is_idle(pse);
+
+       if (cse_is_idle || pse_is_idle) {
+               find_matching_se(&cse, &pse);
+               WARN_ON_ONCE(!pse);
+
+               cse_is_idle =3D se_is_idle_local(cse);
+               pse_is_idle =3D se_is_idle_local(pse);
+
+               /*
+                * Preempt an idle entity in favor of a non-idle entity (an=
d
+                * don't preempt in the inverse case).
+                */
+               if (cse_is_idle && !pse_is_idle)
+                       return PREEMPT_WAKEUP_RESCHED;
+
+               if (cse_is_idle !=3D pse_is_idle)
+                       return PREEMPT_WAKEUP_NONE;
+       }
+
+       return PREEMPT_WAKEUP_PICK;
+}
+
+/*
+ * Preempt the current task with a newly woken task if needed.
  */
 static void wakeup_preempt_fair(struct rq *rq, struct task_struct *p,
int wake_flags)
 {
@@ -10135,7 +10217,6 @@ static void wakeup_preempt_fair(struct rq *rq,
struct task_struct *p, int wake_f
        struct task_struct *donor =3D rq->donor;
        struct sched_entity *nse, *se =3D &donor->se, *pse =3D &p->se;
        struct cfs_rq *cfs_rq =3D &rq->cfs;
-       int cse_is_idle, pse_is_idle;

        /*
         * XXX Getting preempted by higher class, try and find idle CPU?
@@ -10172,22 +10253,14 @@ static void wakeup_preempt_fair(struct rq
*rq, struct task_struct *p, int wake_f
        if (!sched_feat(WAKEUP_PREEMPTION))
                return;

-       WARN_ON_ONCE(!pse);
-
-       cse_is_idle =3D se_is_idle(se);
-       pse_is_idle =3D se_is_idle(pse);
+       preempt_action =3D wakeup_preempt_sched_idle(se, pse);

-       nse =3D se;
-       /*
-        * Preempt an idle entity in favor of a non-idle entity (and
don't preempt
-        * in the inverse case).
-        */
-       if (cse_is_idle && !pse_is_idle)
+       if (preempt_action =3D=3D PREEMPT_WAKEUP_RESCHED)
                goto preempt;

        update_curr_fair(rq);

-       if (cse_is_idle !=3D pse_is_idle)
+       if (preempt_action =3D=3D PREEMPT_WAKEUP_NONE)
                goto update;

        /*

Best,
Josh
