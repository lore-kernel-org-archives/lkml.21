Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525477;
	b=Zn4WJAE5VPSqD+fUGc0sQyZIDtQQLy2F+/IhcJ8fe5lCm/UwLSN+X/nXMsO9veOrCHf6
	 8p/ISv26XRZ4TJVnigSHekDB/3/Y1vDs3yblpPSDJl/2ozSwmd+p3Np0Vzds7p1oCogiC
	 wBPWR/eZUqyppywwfgfEO70YGcCH8WsOo3TYrrW5kVzTaxRSv3zgH2Nab6AtfyDe6UMdT
	 AvFQdolLV64Pa1OxJ2qtAFh5gyaT4kHDaY5i4bo4GIWcBMe0ZWfSO6PMfaemyzNVemvYg
	 jlpJSB9XRBcjwZyj3HD+SqUSIILIfTJN3hlf/47nr0A/stPLHSKMEky26gzS7IukyWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3HlkMBhhHLuWj+/8C3ZHrDotFku+72Vxef5WXHJ/XQM=;
	b=5eMsszbKdjqISY9MF3USG5sHyVr6GNsnB4Fa8rQaw+GSMtVInCr/+zlHtx8NfzQiB779
	 ymwf05F2oZfPu2XGT7XYjlnA64B/HCYiI38WmdLyJ84r8dOLZnWfq+ZjFV1a1Nwgve7A+
	 XGYf/y8/dSIZ0T5Uc1scGogyCsyXiTGwlq1L9iMriYQvY+S74Hyb06lV12UzyNN13KKRV
	 xNVh6WDJZgcb0D+lpRQYvVX+TFoUIKLScCrtjarxNgHm86bD4gzGHybwC3F6OgQzCL8gO
	 4Z7YJ0nYfPgk2nBUm0M5b3xQCCGKga7BkYx4K7WNNhws4qT0qOX4GNfQR5qDM5Y9oBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7AcnYyf;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E87606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E87606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7AcnYyf
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1223227c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525476; x=1798130276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3HlkMBhhHLuWj+/8C3ZHrDotFku+72Vxef5WXHJ/XQM=;
        b=k7AcnYyfRtR7ZZzYxEeD6CpPACTGuRnXCeFDGkz4Nyj18beveBZN+ItByzfZg4PwXA
         Y2VEUYhC2yxvVzd6/FmVTv8ORxCoSDZ6TgAwpumrdXa+sOL0GASdFHr+ZVF6HGra03x5
         zAWamqGnNl/Tp/HNMDFAsT4FYeYkVuINcGTXe1ClMf4Xt6lEiVBqq5GmVkLPse3DrtAI
         3CFZv2LwpPSblYn5IEuF5AkH0lCWnpXisQFagD7mJemr3HwvLXw15t1v7i29ejfn5AhA
         28hkIrriF7sjsf+0e6KpBw/D/+L/l3h+IRBIyevjoRhq7BQ3YHc/hPnO4VNRWcn6iMxR
         mCKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525476; x=1798130276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3HlkMBhhHLuWj+/8C3ZHrDotFku+72Vxef5WXHJ/XQM=;
        b=R09A/ThH/ec51J/IBliGmFYPE3Hsx+/0jtOeuB6Rq9JyGwKadV/9ZTMYkbwosIX6M/
         29vsj1P9hUMduQf+aRXQVM41h1xRJezG+InK0RKP4R55K7VTv72afj04w+fWgaX1A/t/
         1Etm/qJaZxgpEquqQqNOfgkGjCeC2mYDRyW4gL/l1pt67szYB992wzID5fsAP3WsyI3C
         HXD7ZtwoPFFUSv29mPNRCIljtKdEYKZn98wzOFHWvVnC/UIs+Rn1EyWZn6Er959UzWMb
         GQR7XoiYI70uahGAz3cUcseEULp0qsK1/sLWLcM1X04zVNhqIKLWw39je17TgZ/keGdi
         kBJQ==
X-Forwarded-Encrypted: i=1; AL+hErErbiFg5afwF1i7aFIAem3nYFrUei1Q7Q4EPI+JyH/VqDIIs9vIlmW1zkEgGwKPd4C+8PJPxfR+zSJb7U4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2ji2xQt8B00CwgBNvFE/u2PP1tSpk3i5vVDQ5QNMeybojPWbk
	OEkehvtZHlHaJCrIrMVcCcQfxD4gxvzFPrbdpkIh/iSVTZ5S/3/T+ZTC
X-Gm-Gg: AZFdTZeOxrxZXFDp5gE0PbQt2qoxDRLrNN3v1ahkIbnJV55IU1LDuHrGsVe8OMPhCAW
	q5SbmmLBOElWtGxJ/zd8MkIMzaECcMW43WneBjFzUtYYkqugWMQxNbGM1vCAb7ZHVQMTv0dHr52
	JV0NLCJoz+gPhuPpYyJKmr3u5yPLlfWadrg34ej31mhyro9+vXjsAuICpnPUFYk+oYJaDf2ii20
	YTYgCmgF4gMUiHEstfvRDgzGIU2NDA1EiYXXPwAiXOawDgH55E2rgCxWMifW24C8DT5Fufu4J9P
	8lrd+/aSb1V7tv4EwX36HZLOqrOyCLTtEAK3tDqqR2mTn0Ow1cM444UTEVF11O9UrcLwWpNeqZ2
	jwXkYivWo8Hr9DTqcnsN0bD+Mq14AcENSyeq4m4Galob3go73LSK2hFVbWdkpNHb03qHejFLz4a
	S8GtKSYKM/jeSN2uqNo8CkU1IjCcPW0Wult2QcK/CJjMlOb/axqMHeIYMMXs5kF45RVLhcag/0/
	/ZtB2KOs3jqGW8NvHAw8VkILFdHT1li8oxK9GLnDKjotZNG1/x8dep4oVVbHc+yehFUsAFHibmr
	P5lBsZrBqE8BImcz45y1s9bwxOAF9w/i4csm5leU7XCt0bjhlIoHbPrYge4=
X-Received: by 2002:a05:7300:7247:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a725b2caamr3096092eec.9.1797525475248;
        Thu, 17 Dec 2026 08:37:55 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm18799135c88.2.2026.12.17.08.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:37:54 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ricardo Ribalda <ribalda@chromium.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH] media: uvcvideo: Fix lock order inversion in uvc_ctrl_add_event()
Date: Fri, 18 Dec 2026 00:37:48 +0800
Message-Id: <20261217163748.3968953-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217162948.GD3225@killaraus.ideasonboard.com>
References: <20261217153434.3949054-1-xyangxi5@gmail.com> <20261217162948.GD3225@killaraus.ideasonboard.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 04:29:48PM +0000, Laurent Pinchart wrote:
> How have you tested this (on real hardware) ?

Dear Laurent,

I have not tested this on physical UVC hardware. I tested it on mainline
7.4.0-rc7 (with CONFIG_PROVE_LOCKING=y) in QEMU/KVM using the in-tree
dummy_hcd and raw_gadget drivers to emulate a UVC 1.10 device exposing a
Processing Unit Brightness control and a status interrupt IN endpoint.

On the host side, one thread loops VIDIOC_SUBSCRIBE_EVENT (with
V4L2_EVENT_SUB_FL_SEND_INITIAL), VIDIOC_DQEVENT, and
VIDIOC_UNSUBSCRIBE_EVENT on V4L2_CID_BRIGHTNESS, while a second thread
loops VIDIOC_G_EXT_CTRLS and the emulated device streams valid control
status change interrupt packets (with a 30 ms delay on GET_CUR).

Before the patch, this triggers the lockdep circular locking warning and
deadlocks after 5 status events (0 subscribe iterations completed). With
the patch applied, the same test completes 476 subscribe/unsubscribe
iterations across 796+ status events in 25 seconds with no lockdep
warnings and no hang.

Best regards,
Yangxi

