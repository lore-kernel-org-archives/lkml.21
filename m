Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520911;
	b=a9hkeRE1fe7zNkfYl+eOHp8Lrv4IkaxlTpQEmzey32RjnFlTV3ZkzgMB1Dukp3DPU9Up
	 Fw5Alg9/cJKZoptjlLY3p4sQ+JXsL5kdKAwPN5mnoq5+Ee+bRO7kWwWabxPLSQX+Unlln
	 t59ruKuVSBHqkEEf1qfA9pSBKv4LblaNOir8GLLK4tf373Qa/lrX7bW9x6Gw6pBIiHaGk
	 rVpUpjXua0qsm2pWIOUs9wcp7+eSDy7z4UpG+lTfWrUKwHpgb+e1bQqYVhf4yImWwz4sp
	 bPBAsSVqIXG4BN2IK01Kgie/OPVCbInexqWo72iBRu+3TSrSxCVVL1oGKEnCLJIqj6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KtL5UVGrU4j0L+Zgydb+9WDgNNmaqlr1WgZO7iYhdBI=;
	b=rAMjED5krV1168Ldylp2TJJ2rao4ADbp8A/OxgJK3fFRKrIZspLawiSr72ppopPqB7cG
	 5Xn8ikVR9zeA5M9dPG+HwquOeazdW6JVR90Hlya09mozBfh3IPr7my27Q7FWIvOhHk5CH
	 uERMF9SerN+eaHDLbfku2bLx9PK4wEbpyDYIJtawQZgWj7C4WBAwPAvuhroohktjOz1Wu
	 x4nyukAInED8Zmda3rcYHsJsplbEznfgEJMl3F4YhL1/OGagmCIqv3JKRFai9fqZqI167
	 8uTs2d1YpGqCHHTbPihc+KTJ90kzqqSHITBoud0yMfKg0UZ6857s/i0jkef7dShLUeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kecePjCt;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BCE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kecePjCt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso89549f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520909; x=1798125709; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KtL5UVGrU4j0L+Zgydb+9WDgNNmaqlr1WgZO7iYhdBI=;
        b=kecePjCtOgPtYY1wOEbP10mPl7ZERfm9Vx28z5FGQRTNhkHQ6eNbvEXoukE6gBLgV0
         ZhZpTt34m2+lMmBc6fnI99d5koBA14igCG+UKwXGN3XVJbVkjEdM7x2RyENc2cKbu3I9
         i1bSL4usr9wQTC2nWB/bb3KLXhKM5qJ7WtJdlaIW0rpBNeCPqtNk8ly/kxB4zoU/NNwk
         kUDBT1C4LIhUix5RSXvgJFQq4PYJ0FkiujV54pS57RntE7DLkKtitXKHAnrW0Y1PbKMu
         LkG+UsVoZg362zqZkglBEZgm6czjUW08U34IMmijMUET4iKnf9u3ApekrXR77sBKobPG
         HW5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520909; x=1798125709;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KtL5UVGrU4j0L+Zgydb+9WDgNNmaqlr1WgZO7iYhdBI=;
        b=LvAFNWWj4fN19NoJ7zgkPuPlolpS/FHopKFORluNwgoo1boPwQVh/1kPnvT9Sj1EYn
         ko6ZNDcYkbt//ag+WqF8NcWpiqd9Js/oI6lSt8UGLjdTfRWf0qGdpCIeNAOoq0U2iFQn
         5T9uK96BwigOKPKXkuZC7RSmVP0Z546sX2JeCYdB1bZnn1qMiIa4Q8Y3JS3RyXaFzsV/
         Wm41+4pyCsdcpeTNPCLb0zR7lMrJ1aYgezWSRcKCWo9ywpwpKdcRN/3iGznq1j9WCxd5
         ZNV01Dj1byM0ghhIcjeqnFE0vQpN5MNK6QBX9oHiaCbm8T8/RS/EqdyZGZ20BKuln2y8
         wcIA==
X-Forwarded-Encrypted: i=1; AL+hErEMdCUXg5n/FLCYud12LJmVi6rFk6h/Ol8wmR60kaExSTUsDLij13TYcZwIr6ySc+02++VjFsVSCpU9x3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ1Bu8z//p9xgHpNpvV7EzY17VI97AOfSPMUuusdGzG75KqxX/
	05lkBeJERuHz6Vqv61MGmvxHnzqeJl+f6r8ca7PSciici/kTY+CEeu6T
X-Gm-Gg: AZFdTZfxDhSyXeDp9MTLITFeNjswYwt7dShRrcduTNx2niGcjKp+sdsObYQXguwugp5
	3hdgFKKK41nk35cbPAKplbeOhtl58ZnrVqb2X8sa8y26fmonq12mAlc+Z99HRNIEtyqv6DlmGew
	rL4FZT+0iR1f9HNPX+N2rTxQAh0bnZiKhaLvihqxEGQZcCN8sEXJ7FmT/xs6yoS1Tfr/hJQYV8E
	q1Gt5PF2O14JIj5qDUZg4f9i1Hzo2NKmrnAXKQhJkfJI8UgD4mGMx4TsGn2oYtbExsY1YrKPloS
	HkqUNhF/maiTUUxdkMflB0NkLDTFl6i6UIuCF9nEleAJA6zZGaWR8UuS4iGJKmE1kRKzonHFOPN
	VDzoG2SdxNAHPVbCF79Xz3rB3kq6CoUqKIiMzs81a7Rsc3Y/e4JFCg26qDSupGUpPLL97Z2iQn/
	60pmNBbDNQ3IOFQCmht3JQWPr+aazW7y4yr9IcluXHG8RR6rQvREbMo6NcFZXixUdnbnzMtJRDJ
	1roRraTkWcd1GRGGfGF0y4wMrFtEioVJ0T9MpHTmWvxlKNCYsDoRmIQGWAUg/JJJzXGkRAbC+WT
	pokynY/L+K/c9W+seSX1yJGIfP302ae3qm3A3bIp6bUcPuRnOlwVow9Dzf4bfgTFmfw1QHEbsUI
	fYA==
X-Received: by 2002:a5d:6f16:0:b0:48a:f5c5:d077 with SMTP id ffacd0b85a97d-4ec1af37981mr4019796f8f.2.1797520908936;
        Thu, 17 Dec 2026 07:21:48 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm15037472f8f.14.2026.12.17.07.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:21:48 -0800 (PST)
Date: Thu, 17 Dec 2026 18:21:44 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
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
Message-ID: <ayPjyQ4cCiAp3t5e@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <ayKY7iNsNdyvJZuC@vingu-cube>
 <ayKdfqM1CY_RKCeT@scheduler.schedules>
 <20261217063727.4023795-2-soolaugust@gmail.com>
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
In-Reply-To: <20261217063727.4023795-2-soolaugust@gmail.com>

On Thu, Dec 17, 2026 at 02:37:28PM +0800, zhidao su (Xiaomi) wrote:
> On Thu, Dec 17, 2026 at 01:57:41AM +0300, Kayra Cizmeci wrote:
> > Let's say we have TA, TB and TC. That is by order their vruntimes are:
> > 5, 8, 2. And their weights are the same. Now the V equals to 5.
> > So the lags are again, in order 0, -3, and 3.
> > So now the real lags are:
> > TA = 0, TB = -3 and TC = 3. It is the same as above.
> > So, am I missing something? Which is a good possibility, I'm writing
> > this in 1 AM.
> 
> I think so, in the general case. I tried the same at runtime (single-vCPU
> QEMU, cpu.max=1ms/100ms, three tasks on one CPU, v4 at be663060d1 + the
> debug hooks):
> 
> - The saved lag is taken at each task's own dequeue, so the later-dequeued
>   ones see a V that excludes the earlier ones and often get 0:
>   saved=[-86285, 0, -3451] vs all-queued [-86285, -136183, -205603].

Yeah well my whole mail was to explaining that wasn't a problem.
Above.

> 
> - At unthrottle each task keeps its saved vlag at placement, but
>   place_entity's inflation moves V and the lags of tasks already placed.
>   The final set differs from saved and the order flips in about 40% of
>   the cycles: saved=[-9434, 0, 553706] -> final=[-123046, -123046, 553705].

We already expect saved and final values to be different. As I
explained above.

We wanna keep the *real* lag of the task that is to the V
with all of the tasks getting throttled with it.

> 
> One catch: the throttle task_work is deferred, so a task can run between
> the throttle event and its own dequeue, and its saved vlag includes that
> service. So "all queued at the throttle event" and "lag at dequeue" are
> different instants.
> 
> So your "back to the original set" holds for the equal-weight empty-tree
> case, not in general. I might be missing a path where the throttle is
> immediate, but that's not what I got.

I don't think so. If the original set is kept. And again, if I'm not
missing something.

> 
> For this series the unthrottle path matters: the task comes back carrying
> its saved vlag, and the idle shortcut in clear_entity_local_lag() would
> clear it on an idle CPU. Skipping it looks needed; my runs are consistent.
> 

Yup.

In any case tho. Thanks for testing!

Cheers,

Kayra
