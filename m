Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183131;
	b=nKgl0qcySj+CK2F8QqGoNKc1DzH4rHdyvWMwcNAQ5lX7v56WlEFMjCc38cFpBYLj9lQe
	 gZlY6UtmhdkiVBNH6y80XdxwoI04uwnQ8FEb/Dut2mRrlXL/Lz8xXHtFMzHWCnOTU/CSK
	 5ItaxUKtw0RmGr6Rufal1ERTfhTb6XyNVOkB/QxG6+BPGs8/zTca9N2faZB/kWEPgC2TI
	 FuR001IrSyqCfZnCt8c5Fc3cGfmzF0vwvxxcymSHz4LzrpX35oj+kcs3LjYxiqT5BRlHr
	 1Stv1kBc1G/tvuRZ9uABhVrKp6w26MoyY/UffM1fUJEoJo1BFbTX+e+55QPCX90eljQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=MYNsuv7pEuB8n32ROT6kJHLPeCzDMB/NT446Mi5H05Y=;
	b=sBwFO+PEbkwxfsP2PFLoDkwk+ERWvWTXmAJCrtbbgEan47qis3UFZInc6OQxx2hw346c
	 DOxc1L9M8su5ppzoSAFHnJL4phXaWI3/jrz6IwrzzWfxmlOrQcv4gbWWblIntwbnhjCUj
	 5aWq+6OeG44HNS4GL1ztVeem9+uL6UDyXkq8bGfPMV5Fy7q4bRsu3mUVA53/7c3rON5wt
	 s19agZU06Au63ay2lu0/szq/a2DUYErPxv166b0oM/L4WpZ4TES6uMThX7AWoFaiUfWV8
	 xuZouxCD5ShnqXSPj7dhx3vRE6+GKIWYRx+3DdoaVm7f4TKbX0b3eHSyOlM2pLT4iQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptve9VAe;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7411D606A337
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7411D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptve9VAe
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4276127eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183130; x=1798787930; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MYNsuv7pEuB8n32ROT6kJHLPeCzDMB/NT446Mi5H05Y=;
        b=Ptve9VAeLrL93nAEMrUxikG9uIpuV1L2UV1P/A0ZqKHrHxQhYu6R1TaUIpfpqKa4W4
         nRQXrJLhfUTdLbt+7jsK6wnwlxUmNLsvR53hgrgfwNRTswAEFyqb9bO04HO0um4YZ7ZL
         2hDjoBCwAaFr/DaWnkBfrT16d08QV0K8fc0r3Q0AWQ9nlU96m3wAXd4CvYE9V1CcsF5V
         qEdBytf/qieW2c0X7bBQsqS6VkYKYttSmAYAFlPjmyyYfBhYKxlNJIWZnfJCveCeTWWq
         j6Ih60/G9c/4DgdlcFBRvEgRt3CRHBOtfgUi2NB3L5mqV1wUmq2d6/PvYdaxb0Lb7h+q
         2EKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183130; x=1798787930;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYNsuv7pEuB8n32ROT6kJHLPeCzDMB/NT446Mi5H05Y=;
        b=JcOZLT5eLYO3pgV1HD1lRazaat9dfuEU3Pnj+CQsH/2l4dWjagzUilIYrFLf4OKV5p
         BaBZEspxvkTUhD8OocaH4N56Bxj1HU0uiB7eVTgaEge9d6pZtU+jkKWRx7+U066D/VA7
         c7Ue9c68CgrWJN4H4T1xrXGuJTrqVGhTzn6SiXfpOeSQqK4lbGzekmpnoj+9Gq0GdRB2
         SCAnMpRU4jmGZtTV8yJdevvF0/X0cSUYeJDcvzbbIJ2P6mmtWnSE8T7mf8bSmFViSLOd
         /z5lj+eBoLFNIRiF8Q30JluWQHqT7ap3eyzRUwbMwR7sDG6fNHPQiF/yvYR0kKlBwzh5
         FlAA==
X-Forwarded-Encrypted: i=1; AL+hErELDia2pTbaXdC7o4gGH4m6a8SsmlR2lwSmmNUD5fMdzuRTS1aPbPjYZdEj6Ax6rNpvbxKO6TkGV5lPLvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj1FMIe+FJFh6MICVZBVtxSNfXxAHq2VReIeSmwLIWhXzEIaw0
	2ACp8JFj9XpHypR/IXxHMyBQA1Hkbz7wGPtEAezrX7jFjt+hUdw0ANLs
X-Gm-Gg: AZFdTZesnIJotvLn5hq8BFThNXRWRPi6jhSE1t1G1t24TuV9a6LAR5vthRXek8RaOdr
	WAmWzzz+q+yXO+0CnJ9EHBMyggp4rYlQMd3syCbnGrBKGyHyoaX22DhOmuXgNlFEbttFOXOdCKW
	h4+e4sYCHFKICEYwdrF1vdm4fiAwdGAgRS1igABWnyqpLJBkf/klYSi3G+g3Ax6OTcYUVtePeub
	KZZ29jjORhGgSkChQu+CMseXkp8a5eUI4ZQo+XgcI2XrkC2wcvQoQ/7iIgMznncfC/sIYoN63Yh
	QNDsyfYsgsZ9G8azxmIDJBQWBGmg0WWwykDQ0kOkho+YGIZAKWgs8ZpPqXQMzpg0gqCOOTsmsxa
	Wfg7JQ9TT+0JnujFHtPLJiAQIn7FcvgfvFS377EB9iyVYK4Mm4ZeYKWMTEpvXneWaNi71BEpNHm
	xaECq1mmnE328DzhX798LUYDzyxOA7KrGRMmjbgpOCUrHkj8nQmX28i+foLQ/MJWFIThd+1RpSq
	NyqN/yOHWl3LUycubMfGF9HNqTMuZ+bIrFs/m8ku/2aDfREqVdQbJzze6vZIqYLzzrHBTY0JWOm
	r/KnRJUzcQnQJBzVWfOMuMuIp1JuGyQZw+DyVBXRLOZQrdPuD4xUXESvZ2hXtaRbpYcD2Ru0TWh
	L2MJawEaHIsDBjCXM2GcoJA62Jiuh0SywoNc91nz/Qq9E
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr14606943eec.28.1798183130349;
        Thu, 24 Dec 2026 23:18:50 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm12438174eec.2.2026.12.24.23.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:18:49 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
Date: Fri, 25 Dec 2026 15:18:30 +0800
Message-ID: <179818311077.1313681.13179927149265891617@gmail.com>
In-Reply-To: <179808258570.179043.2382539598652810530@kernel.org>
References: <20261221032225.43089-1-shunsheng1218@gmail.com>
 <179808258570.179043.2382539598652810530@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Thanks for the review.  This v2 patch has been superseded by v3 [1]:

  [1] https://lore.kernel.org/all/20261222084816.1993819-1-shunsheng1218@gmail.com/

Summary of the concrete changes made in v3:

> - [High] The new drain of orphaned dev->done skbs can hit a kernel BUG on
>   a FLAG_AVOID_UNLINK_URBS (aqc111) device.

Addressed in v3 patch 1/3 ("net: usb: usbnet: avoid resetting BQL queue
for FLAG_AVOID_UNLINK_URBS"), which skips netdev_reset_queue() in
usbnet_stop() when usbnet_terminate_urbs() did not run and in
usbnet_open() for FLAG_AVOID_UNLINK_URBS drivers (aqc111 and the
AX88179A-family driver).

> - [Low] This Cc: stable patch bundles many independent fixes and
>   behaviour changes into one commit under a single Fixes: 04e906839a05...
> - [Low] The commit message and the usbnet_disconnect() code do not match...
> - [Low] The new close-path gating in rx_complete() and tx_complete() is a
>   lockless flag check that is not atomic with the timer arm...

Addressed in v3:
- Split the series into three commits: 1/3 BQL reset fix
  (Fixes: 7ff14c52049e), 2/3 EVENT_UNPLUG preservation and gating
  (Fixes: 04e906839a05), and 3/3 disconnect teardown cleanup
  (Fixes: 04e906839a05).
- Updated the patch 3/3 commit message to match the exact post-unbind
  cancel_work_sync() calls (kevent and bh_work only) and document
  netif_device_detach() and usbnet_purge_paused_rxq().
- Clarified in patch 2/3 that defer_bh() still queues bh_work for
  completing URBs and that full teardown synchronization relies on URB
  termination and work/timer cancellation ordering.

> - [Low] Point 3 of the commit message says that for
>   FLAG_AVOID_UNLINK_URBS drivers, 'bulk URBs ... can remain active'...

v3 removed the soft_unbind mention and replaced it with the in-tree
two-interface CDC status-endpoint case.  For single-interface
FLAG_AVOID_UNLINK_URBS drivers (aqc111 and the AX88179A-family driver),
USB core flushes the interface's endpoints in usb_unbind_interface()
before ->disconnect(), so the down-state usbnet_terminate_urbs() call
in usbnet_disconnect() primarily drains orphaned or just-completed skbs
on dev->done and ensures bh_work cannot outlive free_netdev().  I will
wait for v3 review feedback and, if a v4 respin is needed, tighten that
commit-message phrasing and revisit Fixes: attribution for the
pre-04e906839a05 teardown pieces in patch 3/3 together with any review
comments.

Thanks,
Yaohan
