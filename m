Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896836;
	b=DNQTSQ8BltClYFx9YwnP/k86hRmZvc6psaDQc2rPoYDhlkPrsWE2RTNXes60/w8TA2la
	 jlOqyXZ6uxF+ZPiTWgg3Oo5KC9fBTwfaR4sCkSoOVFlVE3sfccYPJr0cAfyajvbf3rYMt
	 mUo6BjchYqFPuEK4Me9t6JXEbad0ovTW3JGIYtKIHH/Bj1MdLTkR9qsvIywh5wr7pSNIp
	 g60n1flA2Dv8vijvPfz4nYbvOUd3uYiLCXT5JLIiiML0NsEJs1BGS87nnb1DxIboc9/3+
	 Sdf5K0r3tspec0SJ9n35TCiBHJP3juWGpVSjthXcygT94u6tHtjUvuQeGTcVJaQbDGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=LaEhiWeuG1dL8c58J6/9OPjU8Q1o1htvQJvTyjigbSg=;
	b=bMrbp4SZuupkEUhv48vgJLDBScFKh/jCmC2SqNxooYjhVjLGbXxk+fphuocfjHmPvnPd
	 EHPqudGLib//hSyPrWV25zYxxTRXuIEipEQxADCwhZbc21IwnguzNV4MgGol7cMQbMiu7
	 BB9i6O3eHeQWKotOgaVCTfnB6yv/p7HO8r3W8TP56OBFPL0WFCST3qTgOD2cioKU5/AWb
	 SUMNeeeilpe25zq3MTtEVH/Jv1Bj+qX8dobTcZPWDCGFjQjK4ae5fStqPhq7eQJDenkxD
	 D68fiWYaVvRmb3feLnvER5AJzt4Gl67m3HzO9sEVqqfyUjxld0dW/uzFkf39WCP/eGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlGKvM4n;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B282606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B282606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlGKvM4n
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso442707a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796896836; x=1797501636; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LaEhiWeuG1dL8c58J6/9OPjU8Q1o1htvQJvTyjigbSg=;
        b=LlGKvM4ne6Wnf00hqHtMy3g8+xuhHKhGhNpSnz5l0k8KUtDNml5PeUS7vK6tmzitLz
         aiU6j5gcpbpQ4jYYv3Vh35onv5Ps92pxUxhEzwofTBSdViq2uEzJCFv/eft5X1omc3He
         tHc5xc0b0mQqv2WpCtgeSOnib/hjXOUY3eo7jznJOKBkGE/PjcPOgm0pq7YQThbfL+qV
         ZvPsziIEZPjhmHvJSt+ArrinN7huRWtxIhoaaWYk/WfqaM0kydxU52U1elwMKoqVkR8t
         AWy/Exu7V9cPz/ghi8PLxHyxdW/c0d398XYJMum7QFUa0b8UnGuanNWpvQC30Auk0xQh
         P2Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896836; x=1797501636;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LaEhiWeuG1dL8c58J6/9OPjU8Q1o1htvQJvTyjigbSg=;
        b=MByqLUy0zcW4UT5nVyCM22QvwasWZkvMz2PLLfLkvD52ZtRF8ceGcEmLWy9iG+3XA4
         7H0P7Hzf7WCcxnDEg2ukSthGRl3OXomkDjnPLIZo5ZWOxrCqMl8qgc5ndheYHvJdHgyh
         DCWonZ1CAs/F5zGFw9sYs2SoAZ8QAkwbMBZqzso3PPMIDaQl9u8MQ9I4btXsb+jCjzs0
         6QEGf/qYQdd2lAWq0gB9BINurUrrBmqRn4UwrewHGWnb7S9QVoQ6iZvlFeuPTt577bB5
         t9qHKcsCUUZgaP0A45IW7xedlcYGPg+myArykASVJeoUiYUNPXoOyPm4ouDlryb/JYfl
         Zrsg==
X-Forwarded-Encrypted: i=1; AL+hErF4izn7ninaH1Anau6aCJtvbDhInCo1QTnu+K/u0C7iuuUnpZqH3HIJPK/5KE4QDLF6DQiH7asKMO9gqZg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ng93uhmcCxSKsDlVktrawQMbmknIgvlV5+U1VWrPk+sEnR22d
	x/pmuLlBxPU2dT2Lr+xOh29e2zbCNordn61fPFm8frIrMjSiCfgzz8sK
X-Gm-Gg: AZFdTZe/3XamVvP6WghyxIZbYE23T7NUlMKV37/iGOvG3CMUfzWEMWkbYcMrW11GBZa
	DLO7fD9wv+Jus1prELzFy1btnlnjxd9/JlnCs1xuPFeV0RTh4k5ZjNn6MjJeI4BYqa8C3ONBbby
	reDLOSRElmIcP3sQTI0PLaCeRPgorexokHBMW3STmOZ+w+36t6lpeEydq5bahpH8NiNkW0p180j
	IxiGtNX3cw8o1LjBQe8byhaYBvg0IGJwPQ6IJGVjmReSag4PVhvI/KnAp8dQQSvPGcg5KYUNyDI
	pPkDM/JJ9Xrm72f1Bv+Nx93HHX6VgU9VN/9L2aL9gSTVMMVZXWNKl3jxAHQ9uq/esaDZjgwoPIN
	AQ1lyVpOSzlL6lsWNV7mpCXZswH/ycanTUn7TFnT5yOKWzl6+fCkEXYyvcNc0W1Zq6nkucwYycr
	E3AOrnFXfsvoYus61ef0wn9aDRSkmCiN0aHI3T/mE3XEp5GEeBiA8aCsojnyRdejWBx5fRTTCeu
	yz9Jbt5P567W/Qx3ivapivqiS25F2g3FHmIFqTqj6M497X542nPWMrr5YvCaEHvAFi3pX73A7Py
	YQyF3z7bjxAAWAlSHbvRFjxMr/Y=
X-Received: by 2002:a05:6a20:e212:b0:3e1:4fbc:5ce9 with SMTP id adf61e73a8af0-41db0bdc328mr1772365637.20.1796896835361;
        Thu, 10 Dec 2026 02:00:35 -0800 (PST)
Received: from srsys-zirajs ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473fde5sm3237593a12.21.2026.12.10.02.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:00:34 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:30 +0900
From: Junseo Lim <zirajs7@gmail.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Message-ID: <axpzbZbUEWCRCXq1@srsys-zirajs>
References: <20261208140254.6380-1-zirajs7@gmail.com>
 <axggXZKGbHx-nUXi@thinkstation>
 <axjpX7iENU4Dx_6K@srsys-zirajs>
 <axoo1mM5wfP4HA31@fedora>
 <d9c6e399-1ab8-47cd-9a43-c7894b1b490c@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d9c6e399-1ab8-47cd-9a43-c7894b1b490c@kernel.org>

On Thu, Dec 10, 2026 at 10:03:11AM +0100, Vlastimil Babka (SUSE) wrote:
> On 12/10/26 05:36, Hao Li wrote:
> > On Wed, Dec 09, 2026 at 02:40:18PM +0900, Junseo Lim wrote:
> >> On Tue, Dec 08, 2026 at 04:00:16PM +0000, Harry Yoo wrote:
> > 
> > [...]
> >> 
> >> > IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
> >> > racily reading nr_empty/nr_full to solve the problem (just like what
> >> > rcu_free_sheaf() does now) or am I missing something?
> >> > 
> >> 
> >> The problem is that the task can be preempted/migrated after the check,
> >> and other CPUs can pass the same check concurrently.
> > 
> > Maybe we could add a MAX_FULL_SHEAVES check inside the critical section of
> > barn_put_full_sheaf to keep the full sheaves within the limit. That seems like
> > a simple way to limit the full sheaves.
> 
> I'd try some approach where we allow full/empty sheaves go over its limit
> due to a rare race, but check and enforce if they are over twice that limit,
> so that we prevent the adversary workloads, but not pessimize everything
> unnecessarily in advance.

I agree with retaining the existing limits as the normal thresholds
while enforcing a higher ceiling. From what I’ve tested, an adversarial
userspace workload can control the timing of competing tasks precisely
enough to trigger this race repeatedly. A hard cap therefore seems the
most concrete way to prevent the barn from growing beyond the intended
ceiling. In v1, I capped the total, including the partial sheaf, at 20.
Would you prefer separate hard ceilings of 20 for nr_full and nr_empty
instead?

 
> > (There is still a corner case though. For example, if the barn happens to be
> > empty, one CPU might end up adding a full sheaf via
> > __pcs_replace_empty_main->barn_put_full_sheaf due to contention, and another
> > CPU could immediately replace the full sheaf with a empty sheaf via
> > barn_replace_empty_sheaf. That would increase the empty sheaf count by one and
> > leave the full list empty again. If a lot of these sequences happen in
> > parallel, the empty sheaves could go over the limit with no hard upper bound,
> > even though the number of full sheaves stays within the limit.)
> > 
> > I feel like empty sheaves have very little memory overhead, so maybe letting
> > them go over the limit would be more flexible?
> 
> Maybe we could wait if somebody manages to reproduce this scenario.

I tested a variant with the following full-side checks:

(I added the check in barn_replace_full_sheaf() too, since it can add a
full sheaf and its earlier check may be stale by the time it takes the
lock.)

-static void barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
+static bool barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
 {
        unsigned long flags;
 
        spin_lock_irqsave(&barn->lock, flags);
+       if (barn->nr_full >= MAX_FULL_SHEAVES) {
+               spin_unlock_irqrestore(&barn->lock, flags);
+               return false;
+       }
 
        list_add(&sheaf->barn_list, &barn->sheaves_full);
        barn->nr_full++;
 
        spin_unlock_irqrestore(&barn->lock, flags);
+       return true;
 }

@@ -3309,7 +3314,9 @@ barn_replace_full_sheaf(struct node_barn *barn, struct slab_sheaf *full,
        else if (!spin_trylock_irqsave(&barn->lock, flags))
                return ERR_PTR(-EBUSY);
 
-       if (likely(barn->nr_empty)) {
+       if (barn->nr_full >= MAX_FULL_SHEAVES) {
+               empty = ERR_PTR(-E2BIG);
+       } else if (likely(barn->nr_empty)) {

The same adversarial workload still brought the barn total to 40–50
sheaves (maximum 68). That was lower than before (for some cache
combinations, the overshoot fell to just six sheaves), but still allowed
excessive allocation. barn_put_empty_sheaf() was unchanged in this test.

If we rely on a racy read on either side (putting full or empty), the
same workload may still cause the barn to exceed the higher ceiling. I
believe the patch should ensure that this ceiling cannot be exceeded.

