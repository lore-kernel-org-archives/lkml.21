Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798266522;
	b=y6Bl8+fF/5Uf74vm8cP+7vDsWVHmb+c2SOK2T6iw5NyhJxTasMnMfHUMc3+klp4jAsfy
	 ed8WwUys7e8hy7JU1UfCKZWZT0YC5bADvni3vGPE+9f+HoWZNx2cGMZv6Tr7sOOCu8s4C
	 Bxz+uvbVT695MVFJErzyDKTEWd082Cch/XyOxfLWTsaK64nNCbKpWZJfm6Bxss23EJsmT
	 eW/3P0trz6T/msx6yZ59aQ3dUcIRzskg/F8b38+8f0IbpN8dTSyfsF1UlBti9BV5hD0I8
	 lwtfiHaA+sqUAOAcpT0hRdxCS4k/4zpIghJ4wq+wnghwKvg88Ief/VLiM9WLzuUXEaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=A5d5EQBU+rPI5tZERvlZ6k6H1LV36MmTtitFIXGulbo=;
	b=qWpEXAFKthn8OUN9Bas3IQOWCbYrbdP/CQnNt84azpyIeMIYAFz1bY5nIQRVuSXHWwhT
	 ztSzHfcePj6sIEBB4Kw82vz8KeEfnFVjR96U40Wj78ZoOrHg+Djxg5u/obpluQGgkluA/
	 A16bAM2vOtbOeXoF7qoIk4i3ZQiQgeMm+uf/szRTzJGC/E7Eu/0APO5Gw0LciPaRJ3L0+
	 e6WqSj3KyAPNWWDT0CInJ4zIXnL5PF7fHI7YVn5Ae/3cvgNgIIbF2525+K6crThg3V7LZ
	 aolOz3Uat63TzqZXgF+E7YcferSQRvHW9Y5pTS8vgrBLcCfvXT9z75vQrFpf1D1azWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sD14Ao7V;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1925606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1925606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sD14Ao7V
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso1982670c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798266521; x=1798871321; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A5d5EQBU+rPI5tZERvlZ6k6H1LV36MmTtitFIXGulbo=;
        b=sD14Ao7V5HTTrfM1DnQ/XvWdOLtxXpoXhlgiPUZzdz+qwTXGO9KLGqkYOnizsghMxz
         xRJuBnjjxF46fo2VYs1IetqTxR9uTbzzF4BPqzwnF3XJd43//HB6fS5PW4LtPoFReVdC
         eQfiTG7VS39DxU/J7FEQSsaBdKPaw4V8IAnqG4nGUF9NhdJ7+OYa5+ENIQz+1jqxl60c
         hI3sVxwIVkbzq0aHjF79LgqMspPopdfCVYzxu3SUC/LNQn9FAr12LMNpaWgQtCGlIwoF
         YQmdnoHDu4KQF9lPJIoW6VkKTIP7WcYvJom1+RwqlobuZF+nLrrrgQAp3yAXjsgU4cWh
         QrUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798266521; x=1798871321;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A5d5EQBU+rPI5tZERvlZ6k6H1LV36MmTtitFIXGulbo=;
        b=pfN2CSChApAKx+aMw1EvVZj8e+qpmMbbAxBA31hZkzshimqzsE8UxsodjAH9ZDO1FR
         0pDRW9uSuNFmC31t2byptD9g0hldfDIAU86zFxezrq5vbF9wUDaDYbXBVgyrah4FYcOq
         0EqkhOfw7BQvCIqstCmx7gz6cqPaM0wV1tIP15Y44S0Ylm0BcP+IY/KanApS3H7sXYff
         bBTR5vA+Oh4W8OeM4QmiKkC9R8FtPrCG4m3n6oPRW0O8k8ffa4RF1gQcRnjIoB+ca7g1
         PeGwO5HLfjkm2l0MMouhzlyxp6/ZZXuimjbXZQ9ZiLzYL7KOLImt3PKfeoXbLzrPa9Eb
         IeRA==
X-Forwarded-Encrypted: i=1; AL+hErEuPT2FFuDoFAZ3Fc+MUYdJkngt3+cI/M3izTda34DyaWYEcLIVOSzhobuOoLrQF+1h+iG5pdxpG2thmRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKDIcai4WNth07BVDXEcV8RqLrQsGhHrovRhRi+JT+hP2448NM
	u92bwCvFIC5DBTl4CR9ZAxw2oU2GEmEZhQH0pqrhhargyINYAyTdOs/iQbEUyA==
X-Gm-Gg: AZFdTZefMzUyH+GcOW9QXkTTtFOTZs+QRiRq8rpRCAw8ThZxWbTuVFNWTN6424mbSJI
	92F9oIs+RC6b0AYr+3tIT7ZuVKg7Nk2bw7NRjN68fzzV51C1TNNfyiveVEAizzH3OANHvxOKbj3
	OFBGQ7DVs/yi7z0aRbBZqZPN/Et7aX6Vy7U+ywUGHgQdZJZbZh9ONHHvC2+BtviEK3iGNa2sLzI
	9bmbNV2J5upQoY+J8y30UmG+TVtztp1Fzx8XoVW4PAHrUSWjIqW+58rzAL/UTkKj4U3S2jLGXIk
	zMLctBF1ZWj9hXg9xjM+YtxbK8uoKo7BihrEnyj20Jr6UgfWhrc47aNSYpLYBRNHgG7jNbW8J6V
	qJjiLQLFSAntjpXbQbT+RGV9ZoU1zV8gpWF5eg/Z0MwamrQDTDRMlrmTZSwu/DUwrPuAXcZBDFd
	Xd4WwEBAgJNc2QrbQyrXlte8qQB3N36W5dssiC7pBVpxQlfTDq4lqD22rKe/cC6qEB8ANRnfc2Z
	TJmj6Ft+klDe219WzLlqMYwC0uvYvgQJdjNPv0U1yMZ4+6L31tD0Ma5l2SIditAjwnLa4HcNGO1
	GYpxi/ylvX2ZeeRgDnUci1w2HVww0bUZ2YaBoUCIRb3s1Vy5X0upM6F3NuC0eA2QWpqJexlkhwa
	RaYb6A+IjHAq5ES4=
X-Received: by 2002:a05:7023:c9d8:20b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1c9b8187ccdmr12135772c88.26.1798266520601;
        Fri, 25 Dec 2026 22:28:40 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm73556416c88.11.2026.12.25.22.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:28:40 -0800 (PST)
Date: Fri, 25 Dec 2026 22:28:39 -0800
Message-ID: <b7f953f077a6febae9f0b6317a4cf5ef@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH v2] Input: appletouch: cancel work after input_unregister_device
In-Reply-To: <20261213141845.3543691-1-haojiang@stu.pku.edu.cn>
References: <20261212093045.2754188-1-haojiang@stu.pku.edu.cn> <20261213141845.3543691-1-haojiang@stu.pku.edu.cn>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Hao,

On Sun, Dec 13, 2026 at 10:18:45PM +0800, Hao Jiang wrote:
> atp_disconnect() kills the URB, unregisters the input device and then
> frees the coherent buffer, the URB and struct atp without cancelling
> dev->work. atp_complete_geyser_3_4() queues that work item after ten
> consecutive idle packets; atp_reinit() runs atp_geyser_init(), which sends
> two class control requests with a 5 s timeout each, and then re-submits
> the URB. If the interface is unbound while the work item is still inside
> one of those control transfers, the teardown frees struct atp underneath
> it; when the transfer finally times out, atp_geyser_init() dereferences
> dev->intf for its error message and atp_reinit() re-submits the already
> freed dev->urb.
>
> atp_close() is called through input_unregister_device() when the input
> device was open and not inhibited, and its usb_kill_urb() +
> cancel_work_sync() pair keeps struct atp alive until the work item
> returns; that is why the use-after-free is only seen when dev->inhibited
> is set and the close callback is skipped. atp_close() is not a complete
> barrier either - usb_kill_urb() runs before cancel_work_sync(), so a
> running atp_reinit() can re-submit the URB after the kill - but that is a
> pre-existing issue in the close path and does not free the object under
> the work item.
>
> Call cancel_work_sync() after input_unregister_device() and before struct
> atp is freed. usb_unbind_interface() disables the interface endpoints
> before calling ->disconnect(), so the re-submission attempted by
> atp_reinit() fails with -ENOENT and cannot leave an active URB behind.
> input_unregister_device() only unregisters the input device: dev->intf,
> dev->urb and struct atp stay valid until atp_disconnect() returns, and
> atp_reinit() does not use dev->input, so waiting for the work item after
> the input device is gone is safe. Unregistering first also sets
> dev->going_away before the wait, which makes a concurrent atp_open() fail
> instead of submitting the URB while atp_reinit() is still running;
> cancelling before input_unregister_device() would leave that window open
> for the whole length of the 5 s control transfer.
>
> The added call cannot deadlock: atp_disconnect() does not hold the input
> device mutex, and atp_reinit() takes neither that mutex nor any lock held
> by atp_disconnect().
>
> Fixes: 5a6eb676d3bc ("Input: appletouch - improve powersaving for Geyser3 devices")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>

This only works around the symptom in atp_disconnect() instead of fixing
atp_close() and atp_suspend(). Inhibiting a device does call
atp_close(), and because it runs usb_kill_urb() before
cancel_work_sync(), a running atp_reinit() can re-submit dev->urb after
the kill and leave it active on a closed or inhibited device. That
breaks the next atp_open() and lets dev->work get queued again.
atp_suspend() also fails to stop dev->work and does not take
dev->input->mutex.

I think a better fix is to use disable_work_sync() and enable_work() and
drain dev->work before usb_kill_urb(). Call disable_work(&dev->work)
after INIT_WORK() in atp_probe(), enable it in atp_open() and undo on
submit failure, run disable_work_sync() followed by usb_kill_urb() in
atp_close(), and do the same under dev->input->mutex in atp_suspend(),
atp_resume(), and atp_recover().

atp_disconnect() then needs neither cancel_work_sync() nor the leading
usb_kill_urb() before input_unregister_device().

Thanks.

-- 
Dmitry
