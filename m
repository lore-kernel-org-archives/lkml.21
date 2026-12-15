Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343263;
	b=Zw/mZbRtaOvOG3ha/78ohn5d4Lrgx1EN4KWNRcm0pEo6oVt7xixRP9eyh9BbTi82xlwG
	 kEusU8j1nzZkvddkrw71sMmkIc2bgR++AruLVyMaZYXSVCK8XsR7FkoiyAQ+dxCnO5t5m
	 HAiTc7kgERv1wECH+KvkX/Pr//xKNpB3t+zpqYIKJHnn4IH83ScP8CbXXYwx0QmpKCFzu
	 yW4/X5YiUBF1h50RTO0nqvP4ajjyn+np+9muczZbmsbwvs2Dsgxe33VxtlkSEY60mdW64
	 RZ3mXtvXtyl0Ly6NjqTd5K3JaH/mizhCQanE62qjbq/7mvmXuCKQK64VESwhvx4qqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r+LTbSQF+Eg41KT6teDHhOPgCc2F856VC1YCZsp42uU=;
	b=bmrdDNSBVrY4zXCc+t2U+jNUGt5Xklxdxo7aUrymzzx76sQVioO89lcPcyiowC97cAtn
	 Ca6v3L2TEgfs6xyWRzVs/glDWrLjUm3ZKAVV9bYRsFXdkQtzSDHs42O2OxkYxBCFJSNHM
	 dgaMl84pn+7CEKYI5IoMhuJlRtQ0oV2nq2EJWspCl+4PWlOqSzVnNLAd/wO2hfEVR7xPX
	 x/E6k5ioCEl08qPLZ2MFErq9XrhUVs7iF+62VOWt1NP5b5Bc/i+svZm/Qjmtr3ZT02zDg
	 btLzhn2qkmq2/BPvSLHoo0VxSYUD0JifWNqqzRDfnR+vZs2XagYP162UIJkMQRIeMwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWbSqth9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95707606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95707606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWbSqth9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso967775e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343262; x=1797948062; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r+LTbSQF+Eg41KT6teDHhOPgCc2F856VC1YCZsp42uU=;
        b=EWbSqth9Aem05z2Pnag1MXkX5Y/jYwJDBWbjhZaFOR+9i3iVA7jfbMY49OTVWWJMGK
         z2vjayxwQOf7mN3OIe1uml1w8hnWZf11KoLCGAPJCwLytt3kvVkqjqa7zfI5SK3K2yBJ
         tQ6VZMyQT1y2p3UJaGOAQqRdY27j6RpxTHuk/kRWcmWWxpLuMKrS+3dmiAmIlgluGwNg
         3Rzi5Abr+d6MOQDvbs25aF3It4CW/ZT9YzXZXHe9Jn3iDLyT0YZpAjb9UCSzf5NdJYDX
         7HvbhIzEA1+FODfFP5CAgFMoune+/pkwGsYrRNsNwsJa94BszJxMEnr1AMFct6XsXiKS
         Omeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343262; x=1797948062;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+LTbSQF+Eg41KT6teDHhOPgCc2F856VC1YCZsp42uU=;
        b=aJsiGB9esnCZk2ecaHNttZZuhxBHX78p+oknovkBi14bogNe2n3doFl12/vLfjFm++
         k+ONJm/TAAKSyO/TY/0Sa13nfi8A8rmbR9r0bpaR9bQ74/k0iyjIMayMT97jaf+XhEHq
         5jrW5bgegSH5SJ2F8SJ1YmC4Lq+jhr1OKJVNqLyjfN3tELViCEKu4GztW8MMxmwcxE2W
         aOrdSPnVU+4n7u197MNXnVPM+RzrVR8as8B70R9n6iLImSBaD4bh00LxJD9nns1vxFHx
         K5jmsvJgHEdwOJ1lw0+Cziey196H2lm2ZU/QN+DevRBdXvlpw4s+RbxvqxbdnftPV5Zh
         mFRg==
X-Forwarded-Encrypted: i=1; AL+hErHCCghl74L+C3P4QH7643UG1N//ycLbmclIdcCWPnznVDIdJqYq7m/SLj4guYHJjTRAZ4Wh84Hmnoj2ixY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN6F7+D/JCrRikC88GhU/g/gC6wGOeozC03idgAl+jUSe7kBom
	m+r5AtzIioBIkkct7ol7JncTobXIDPXw+3dZu8g1fNPpwm2WJR6oD5wj
X-Gm-Gg: AZFdTZddn+Fu/ZyECvoJs6jLhFpcMWn2ndE9zJukw4owVF6Tk9X1c17QhAeRLAx6BEp
	MxeUNWFGhDK8QxBPRcq/e908k+FDyUVlG6gtgUTGg7SXPDgSdglLPjR9ndPW+X8GdqR7VElPvyg
	Hqyu0Mhp6F2XLSS83kIB89kDuvzTb0fr5lr87e45MWShwmoZ7hppR2wCqHFqeSE+Me0mvOmtm9Z
	o23yDb93ayoMWnL9gF/r0AoqdU7SkBADXygALxvc1atA9REPrs9Ux//1/Sed8Q12HHy49laI3St
	egPgZJLekThhzxA437Ir86Go3MzRHsZr05LGPG36VIIqVihnoCoClXBpck49gXkSeWVcut378M/
	utL4tzdE0zDC/mfGzfkjTh2y2pFjJ9N5mRtHGUOT06kx3xNjPLeNBOPHm5x8iTkCSc+GWf2GRiR
	LszKRjozJB+l17P33fz3ds0mNEJ6c831g6FoP67Y5CvUHgU33FoIko1qRExUB8q0r8XLceAnKen
	a27w5iYFEyu2mqwRH3J1oja1OCksGFAy90cn0U966LgWrEpKk2R20MVzWk/gZE4bD/dg3xSjtXT
	B9y9HjB0P1wYesvhXS2E+58BcDX5fbooX5YsF4mnQ+EWEW2vPnmkVhx6/5i6O7E=
X-Received: by 2002:a05:600d:e:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bd8c17e646mr32473255e9.1.1797343261695;
        Tue, 15 Dec 2026 06:01:01 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm77041325e9.3.2026.12.15.06.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:01 -0800 (PST)
Date: Tue, 15 Dec 2026 17:00:57 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: zhidao su <soolaugust@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	Tim Chen <tim.c.chen@linux.intel.com>, Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayFGYs8LuRNTorAg@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
 <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
 <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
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
In-Reply-To: <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>

On Tue, Dec 15, 2026 at 08:51:21PM +0800, zhidao su wrote:
> > Strictly speaking, a single fair task will, per definition, not have
> > lag. So resetting lag on a change to the only remaining task is no-op.
> 
> True for the task being re-niced, but what about other tasks sleeping on
> the same CPU? They hold the previous idle_seq in vlag_seq:
> 
>   - the only runnable fair task calls setpriority() (DEQUEUE_SAVE)
>   - __dequeue_task() sees rq->nr_running == 0 and bumps idle_seq
>   - a task that slept before that wakes with vlag_seq != idle_seq and
>     clear_entity_local_lag() clears its positive lag
> 
> I reproduced this on the v4 series in a 1-vCPU QEMU guest. Three
> setpriority() calls by the only runnable task bumped idle_seq each time,
> and the sleeping pr/ttyS0 task lost its lag:
> 
>   DBG idle_seq_bump cpu=0 pid=67 comm=test seq=0 flags=a
>   DBG clear_local pid=28 comm=pr/ttyS0 reason=seq vlag=19612 seq=0 idle_seq=1 flags=9
> 
> I also ran the control with the idle_seq increment skipped for
> DEQUEUE_SAVE; the same guest run kept the sleeping task's lag across
> its wakeups:
> 
>   DBG keep_local pid=28 comm=pr/ttyS0 vlag=19612 seq=0 idle_seq=0 flags=9
> 
> This transient dequeue doesn't look like the CPU going idle that patch 3
> describes, and v3 explicitly skipped DEQUEUE_SAVE here. Shouldn't
> __dequeue_task() skip the idle_seq increment for DEQUEUE_SAVE, or is
> dropping sleeping tasks' lag intended? I might be missing a reason this
> transient empty rq should count as idle.

FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
earlier in one of the versions. Class changes use it too. And in that
case we need to really increase it.


Thanks!

Kayra
