Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274791;
	b=0+7iAgl77XDt0ya4PoCa5DrBZOafQ7w2QJ8T68GLUSBPNhn4EEbnCYymTjagmLBIs9i4
	 x14kC8xRIEibrzXgpE1aTyMsj80z/RhViqUX73kyorIBLuLSMU9Xx8ZXVKkfT+S469/9i
	 0nEkHsHROFacG/0o7lIiee6sLJLU+pdO17QQCIs5Bq2TilmpDwiEKT5w6KGkkGf6P7W8X
	 2aAYmGN/vl5gu6K3LNNqckHQ8VYbS69AB13w3s4XoSNnMQ2Oe8W8oXw1TLu9eFuLZLW8I
	 1pq0N/BmaPei371ADu8u9qIyNy63acIVO7nDerv9LPwj9DQTDKm0l5SVNLSU18e40rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274791;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=uQFw8uFf/jsrWXhyZmsdCv3ILSkgmtJgbBjYNJF6vuc=;
	b=dcqtxk9BttOKUlOC4Cp3uYhiQNIJ2Updbjop7xx6NjrBNtKM79oDMHsQyPNBm5MeZB5V
	 59pa7CepZBLZubmb/OfjMlx9x65O7B2DuQ/hUk72w880KSxuf5IpHaq9Uy+4tLD/tsa4U
	 ULXpgu2yB95+y9pD4ljCF2XVP3bpvFRzfnOXd8YpkDi+Enl6dVBGVnvmzGZElv/RwWN59
	 YKHzAaqaztJhEDpN3nmBkjAwuU/f6JerCRrzD+O/9yswyP0pq3utnEVRlpMGAC+K82J71
	 jRoRBgY/zS2Jznsis81Gx2FNyaI7Col9npXxkpZ3/19Cv8eWkO7XCtmZhGkVoUmj6LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2kXTPElL;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89028606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89028606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2kXTPElL
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id d9P8x0Z7JX1kwdBH5xclfq; Mon, 14 Dec 2026 18:59:51 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dBH4xw7THl0cZdBH4x9rPv; Mon, 14 Dec 2026 18:59:50 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b203ca6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=xhYYFxbCAAAA:8
 a=09brT-drh8anoSg3FrgA:9 a=CjuIK1q_8ugA:10 a=Rg6463XBLwNuYgV4He63:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=uQFw8uFf/jsrWXhyZmsdCv3ILSkgmtJgbBjYNJF6vuc=; b=2kXTPElLa1S/s3Gc4WPG/2fDSw
	faHFAxGozPG8DYOgIydsBJ4qGsYGgjM1mpJ9QY+g7t1Njj68USMccmTXPaIFbA13/GpjlF8PTEzFG
	v1cPloVuCRjAEAgISFlEVQ1CYOa7f8uEWOSVWuy0CVEvS49eCkz2nkrz3yypTQ0yn4/ex4xA5E+J9
	VR7SQMFoHo1/Xi0+ZCIkrbfvrQ0v6tjTUBTYL8K/WTTnUs/fDAS7mjgLSAU88cmflV17ZhMadViNm
	vQW7ISnCFfsiy1Nl4Obs6SUTtEOYXL5kLa44GMpZ905Jy+TsYMk93cNxL35iyTaQ6n6c5kzi9NT/V
	bIX4iBkw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48286 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdBH3-00000003W2Z-3yKL;
	Tue, 15 Dec 2026 00:29:50 +0530
Date: Mon, 14 Dec 2026 10:59:49 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Kazuki Shimizu <kazubu@jtime.net>
Cc: Sander Vanheule <sander@svanheule.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] watchdog: realtek_otto: do not sleep in the restart
 handler
Message-ID: <e0875021-a03d-459a-8346-42ccac6bf317@roeck-us.net>
References: <20261214153511.874938-1-kazubu@jtime.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214153511.874938-1-kazubu@jtime.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdBH3-00000003W2Z-3yKL
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48286
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 43
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfA5WTCkdZMdKxiG7XeGguse8osiA2E6IeaYZZ8p6YnFsC/Fg0NqAP6/GkjYmvb4PUSbpvFfzjArt43CJlUzreQLzQOW8kEvW80RVGfdQBLDadgYglvu5
 PxfAD2w714VA9iigsgD0mDMddugpp4QG3VumAsjmEI+hqQQwe661OdF9yhBrwJy2DFdhIA1XFzbW8GTO4vUOvsFe3SfnGhmVEVcW2CMOYG1XGkWXh4z/tmmw

On Tue, Dec 15, 2026 at 12:35:11AM +0900, Kazuki Shimizu wrote:
> The restart handler runs after the other CPUs were stopped, with
> preemption off. It calls disable_irq(), which may sleep.
> 
> Since commit fcc1d0dabdb6 ("genirq: Add interrupt redirection
> infrastructure"), synchronize_irq() calls irq_work_sync(). On an
> architecture with no interrupt for irq_work, such as MIPS, that
> function always calls synchronize_rcu(). The grace period cannot end
> when the RCU kthread last ran on a CPU that is now stopped. The task
> that restarts the system then sleeps for good, the watchdog is never
> set to reset the SoC, and the system stays up with one idle CPU:
> 
>   reboot: Restarting system
>   rcu: INFO: rcu_sched detected stalls on CPUs/tasks:
>   rcu: rcu_sched kthread starved for 6002 jiffies!
>   rcu: RCU GP kthread last ran on offline CPU 1.
> 
> Use disable_irq_nosync(). No other CPU can run the handler at this
> point, so there is nothing to wait for.
> 
> Fixes: 7d7267ae639d ("watchdog: Add Realtek Otto watchdog timer")
> Signed-off-by: Kazuki Shimizu <kazubu@jtime.net>

Applied.

Thanks,
Guenter
