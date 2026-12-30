Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638162;
	b=vBabeMzWMMFPZAF41nXyH+sbIvZGqvN01XVHBbyoYISTtCCnT1ECLc2wGegAEYojYz41
	 0lvOlnm7j8DcsIP3D5jMMeBNpdDq6ACmZ9lK2NjtUZJ0ZfLulFY+ZV0rTR6u5H4l24tMj
	 hlWx6gMu9tQbSsdCjpVGVJPSPcdSXCNPK0P8g/TgEAeAgPb7Qp3Xrd5fqdaxobvicLi7b
	 wKZLZuNv36m4qDv7SHaexeogYrEezU7crS+vxMFfraqZpX8V8tk/IKJkq6IvEYJFbXmOF
	 n3Ik3o2Nqb9cNI+9HH/bPWk5wCT4yRwZG/Y1V8VfepKD1zIdmJEu5W6prWv+63B9mMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638162;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 CC:In-Reply-To:References:Date:Message-ID:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QrsJt2tRxkotN72TBbI+gzp1LDw00+00GJQfgDLboT8=;
	b=KB1Vo8DPvCVZam06fOVRtrRkB6+OGFXKLYnNxxbtaFwsajaO4m1xyTM4B9bd5iakz0SJ
	 ifdD2tlIDR79E/eLWvaiYQCpemiXDWjxW3gPOREPuFZPb5lyQXCMK9lkECmm+1LYTr5QJ
	 fR8ZiZYseV6ElDLzKWdUigPdkg1h+KmHXk7tAfXDsROeTZq3YSIsvwxkoBnBlGUsvJF6w
	 H0rP2Yht93nm9TzI8HAztEgEJ1+pvGaqAnIOmHOrkLwuO7uYJvekGQYrpGAaCW93mJSGz
	 +IOdIxefWvdNq3vtr/oQG1Ysb3/083VjJxbAipXcSeEn3ocVzh9tu0RQiNXeE0BG6fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="twbnHF/l";
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50432606A31F;
	Wed, 30 Dec 2026 13:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50432606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=twbnHF/l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798638162; x=1830174162;
  h=mime-version:content-transfer-encoding:subject:from:to:
   cc:in-reply-to:references:date:message-id;
  bh=QrsJt2tRxkotN72TBbI+gzp1LDw00+00GJQfgDLboT8=;
  b=twbnHF/lh1ZmOP5g/UnbsISLIgBlNUMSLrE0szXe1qJsHUTJfi049ToW
   s1960HfJM1cATJ8x1bFKkHNtiCpf3TvYO5pYIJtNvd1Lx3QUmmNm+DbMh
   QZeUQlE0Vpm6RtS383Hmwy7tqWM2MR9eBYaV9x9qIwyxTLiAaBX3+F+Zv
   4h2EGY+YSHyHiIUk3C2vftrmaQYOysdnbsra+5ws7sijU0Lswgra2c1Fh
   VQYjSRZeERsOUvfTq3PqT+XwY98F9fveSfTS2Ge8rIK81xvi4jxOU9QhX
   BpOhoQNRy1LVJ3hlgDmJWFapANV8NwTKxz1b7+9tiHH9fT7V+Jf7vwjVh
   g==;
X-CSE-ConnectionGUID: coyBpT6IRMecZWaLTBhQ7g==
X-CSE-MsgGUID: 26JCRmr3TdeiwtWwNP+Kxg==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38484420"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 13:42:39 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:28121]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.54.56:2525] with esmtp (Farcaster)
 id b7fea0de-0699-4b03-ada1-9fc83fe59410; Wed, 30 Dec 2026 13:42:39 +0000 (UTC)
X-Farcaster-Flow-ID: b7fea0de-0699-4b03-ada1-9fc83fe59410
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 13:42:39 +0000
Received: from dev-dsk-akiyano-1c-2138b29d.eu-west-1.amazon.com (172.19.83.6)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 13:42:37 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH net] net: ena: fix devl_lock deadlocks with PHC devlink
 param updates
From: Arthur Kiyanovski <akiyano@amazon.com>
To: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
CC: Arthur Kiyanovski <akiyano@amazon.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <ena-linux-upstream-maintainers@amazon.com>, "David
 Arinzon" <darinzon@amazon.com>, Frank Liang <xiliang@redhat.com>, Jiri Pirko
	<jiri@resnulli.us>, <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261229213255.9878-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261229213255.9878-1-wang-p23@mails.tsinghua.edu.cn>
Date: Wed, 30 Dec 2026 13:42:29 +0000
Message-ID: <179863814902.2933.15545353804064224483.b4-review@b4>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Wed, 30 Dec 2026 05:32:55 +0800, Pei Wang <wang-p23@mails.tsinghua.edu.cn> wrote:
> [...]
> preservation on early restore failure without deadlock or lockdep
> warnings.
> 
> Fixes: 8da901ffe497 ("net/ena: fix missing lock when update devlink params")
> Fixes: 816b52624cf6 ("net: ena: Control PHC enable through devlink")
> Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

Hi Pei Wang,
Thanks for the report. The bug is real. 
However we would rather not take this patch.

Both deadlocks come from one thing, the devl_lock() inside 
ena_devlink_disable_phc_param(), which ena_phc_init() calls.
Removing that write-back fixes both, with no new locking. 
Your patch adds a teardown and restore branch in ena_devlink_reload_up()
for a rare race, and it changes the param read in every reset path.

We will send our own fix and add you as "Reported-by:".

Thanks again, 
Arthur

-- 
Arthur Kiyanovski <akiyano@amazon.com>
