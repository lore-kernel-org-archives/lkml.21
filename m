Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048294;
	b=glxCgTyu0p4/wE6s65H22gTFl8Y5pultcfsZhGy5VXOe+3GKLAEAGe1c1qNnSR03mMhZ
	 PZpFoxBUZgB0T++4BCIGebCsYw4+kiV7nmZ7XQtnSVBgDQ+jM30mmIketHyFzsE9R/Pwk
	 Os1PzpNVSAHnzWlZ1KUeFnRsWOhyz6r2wZNVMpMqGk42vSOXnJYgz8Sj3RhZ+FeYMpn2E
	 lv8bDprYqgte+6C66jf2rXEVX0zqZG6bSMEZUeYwnqlISGAbqK1uPNHqR2Opih+T5I9sB
	 kSucC+qQtobQ0zNtBV+1GzqBrEiLaYNEnIhniaijoBuDNFC6ZgBnHm3GFwYPc3I04lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048294;
	h=DMARC-Filter:DKIM-Signature:Content-Type:From:Date:
	 Content-Transfer-Encoding:X-Mailer:To:Cc:References:X-Original-From:
	 Message-Id:In-Reply-To:X-Lms-Return-Path:Subject:Mime-Version;
	bh=Z99rBe2Mf25GYWmxRvRmDL+H5oLn3CCPQtCZ4c+Xnco=;
	b=kYLV19WzYIE+kI+OQza1tZH+kJsj2fFYiGK4QwIDH9x4Mh6v895LIg3MgsWp1LbriECG
	 zMtipwxsilzJEOS1IH9a+FLAhSpHKyGYz/SvuO1nL3E/vUCfkXKMl2nJXTW6o0onHaHEG
	 is2VWmWfzTJOuqGPkFhD8ncW/Y0ev6BjWBRYvgkvMGyYUwhojscP96Eo2nCfKl0Lw/60L
	 wiU5592hCwyriaomhZ4k1NLjIMSq282aMD3SUpmts/f0mAKrhFhy/LOtosK3DgK3rMTGT
	 LWT+u6SzFqxXDgcQ1P8KwoBYHKcnBLLc3SCXKhiSyCdmY98Ammyh91JRTIB6SqyvDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EGeGhhdS;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97CD606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EGeGhhdS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797048288; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Z99rBe2Mf25GYWmxRvRmDL+H5oLn3CCPQtCZ4c+Xnco=;
 b=EGeGhhdS7tz2ZJJmF6nEg681h4PH1RvBKud6vQB1Y/QEyuiFFwq7eM1AQHib58SztB9hxw
 lKoY+VO6BbeuOFwjbYzEPB3h+PcrY2AbzNHaIie/dj+OhNvl+TC6sjZEPpOVESsf/VgGPl
 V/nco+xRUtLfFlPZFP0+Y2vgqc2MOPpbaEIi7xlTs1SYovs0FVQXfQzvFOWUlzoBb3unvf
 adjsRruTHx5G4wlXRo7kBBv+93mvfL1R+MwdidG2USpRGCwWcpa8RMZ1J/K+BosJAmqyfI
 dpAJQ7EqeEGKb6hVNvzgE/CLzPrQKYtqjsNhpvk1s1YREQ0XA9HTTnuEic62Qw==
Content-Type: text/plain; charset=UTF-8
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Sat, 12 Dec 2026 12:04:40 +0800
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
To: "Feng Tang" <feng.tang@linux.alibaba.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>, "Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, 
	"Paul E . McKenney" <paulmck@kernel.org>, 
	"Steven Rostedt" <rostedt@goodmis.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
References: <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Message-Id: <20261212040440.78344-1-zhujia.zj@bytedance.com>
In-Reply-To: <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
X-Lms-Return-Path: <lba+26b1cc7de+184a2f+vger.kernel.org+zhujia.zj@bytedance.com>
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

On Sat, Dec 12, 2026 at 09:29:12AM +0800, Feng Tang wrote:
> On Fri, Dec 11, 2026 at 06:31:00PM +0800, Jia Zhu wrote:
> > Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
>
> The patch looks fine to me. And is this really a fix? I think the commit
> itself provides a basic function for other modules' use, while this
> patch is an improvement for error-dump of task hung.

03ef32d665e8 mentions using kernel_sys_info for panic, hung, and lockup,
so hung_task ignoring it looked like a fix to me. I'm fine with dropping
the Fixes tag.

> Also just curious, do you use an unified 'kernel_si_mask' to cover
> multiple modules like task-hung, lockup, etc?

Personally, I'd set the per-subsystem knobs directly. I think
kernel_sys_info is more of a foolproof catch-all for users less familiar
with each subsystem knob, so it's worth making it actually work for
hung_task.

Thanks,
Jia
