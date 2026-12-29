Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579702;
	b=p9hJlku4Alra+cNSokMfKmBHJplnLvqTEzaX2p3cSdqZHyWUFrNzcDRf/JtHL61v4oYm
	 eh8qNwBfTZvxTkoj7YiA+ou9/h6CXqSuuKSCsOQObEok7B0eWf8oQ9v/j/3QSUoj9bDMr
	 BnAj0GcQdpCwAqArLKgmRvwdrliLv/6ahOBsizsqP4QQacQ6WsiB1BAbHdP5iGIskY6TY
	 HQxLLVoFX1Wbg1FsknHGKW22T4jPpoCkjPw9SwMZmeoPXW0pfXIcj7PdTtOO1/l5opu6G
	 1QTs1m8wRl4yX2jqzlQyc2CItQGyNs/GZ7vQEqWcXvFddMoIPs49jm/m/MHV9lrTuLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yMH6VQwwK0j4zXkDiFvMBpPP9J7QXNQQ4cnOZVtPd2o=;
	b=mqNigrd4l9+PjYBqwL3yCZWESpUVV8fIpbjh4wB8scW5ysKCbgFRjU2TxH/774ZkhBzS
	 Y91JffgjQE59knyYvr8DBzVaNCurPkQexVxCIF9w1ZhUnbCjRJmg1vMzzdSHEFwhDbivF
	 FoUxguGXoESmpNb0ZgEwRgaCuN1WyyAt7U8+QM5I0/NieYu5FRxVuDjqZ8qCZbXNLhyUK
	 pQYxXPGOvpEtwcv/F6Gv6RINGtl/a0lnIJi7cmBYYxLHrhRiqYABSqupJzqUE2SMeB/pF
	 4YWAr16G65N0lxOKUHBx5OzY19YuJYwPT5xVrmmK7EnP0QD/z+6pUazHSy6vkNdo0wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbFdnAZ6;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB04606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbFdnAZ6
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1c68ac7feddso19729388c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798579701; x=1799184501; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yMH6VQwwK0j4zXkDiFvMBpPP9J7QXNQQ4cnOZVtPd2o=;
        b=bbFdnAZ67Lot1F1QewliDmCauUxlnRNCTITovlenRaa8P9F6cetBkW39VEXJwi9A4T
         ow/CIr0kpJjCte07wCpLi35+YbjlU845XYiFw9Y3smRi4MIuwZTNB0P6m967sOxDj1PL
         mXb2veGNJd7Xo2FxQ7UqCdgLB13PNHtLCqpfZU2SOgyiHd8ekJux7eV9co3Fh5DQ7bi7
         U+lot/I4tf9R+5qM59TH8XsBZz/8je0RbRGw9u0knsp97e7OyKd84xERlAZ0Y2RTQyGc
         8pBF1urwoAtN+sy0cKoIOmV9xcNxjDxWbaxPHBq8ST+4JU1606yEkRWSM5Sx5FBleVG5
         nnZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579701; x=1799184501;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMH6VQwwK0j4zXkDiFvMBpPP9J7QXNQQ4cnOZVtPd2o=;
        b=A3VJWXktHBZNxK4UNANysmxGzmE0LddtplePaupGBeFjzrMTKkX8TkH4CB+5+9EcB6
         /s1oaLD/Q00VlJoRTWnTl7Vq1DehJiMbplvi0az1cjObuQVVaWc425y8lNN/R2lUBljq
         2GO6bjNH0UvaMROQ+DJ4YpDo4383je9GvkihRGRN7/5i891/3kbjt5//1RuzwYMbE4in
         Fv3mgSyL1heVZ7hFvh1p+KaXU4aQiOR05F7wl+c2APr8aY43jiUSgGdEzZq/RHiOcQH+
         GBCsUsx7ImSrQaD4QeT8NM2WEe7DYeKxCvOzfQLP2/qPNK28bgmv0l23gUvImRB6ceW9
         HhOw==
X-Forwarded-Encrypted: i=1; AL+hErEhDUoiHWM8C7KjdgsJQ4iPFwCrzSOu78Jg7Tksix9T7Dq6orErBvpau30EXhiewottENqG7aWez+D4Vgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzdH3lFLM+6NyOa4b1h9G/ImEexPG286DJDJF9QHZa/YY8hm8Y
	HnTCfaNoQ8llry+MmjbXoqt7nSOTJ0IB5ErO2jTPLyoc/UyciRwHwYq2NL3N4jV6vgquiUVTT9w
	ZZX8xga2sx8bkkorFFHMhTqOm2rn2+A==
X-Received: from dlgp25-n2.prod.google.com ([2002:a05:7022:b159:20b0:1ba:a4:a0bb])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr23700937c88.30.1798579701222;
 Tue, 29 Dec 2026 13:28:21 -0800 (PST)
Date: Tue, 29 Dec 2026 21:28:19 +0000
In-Reply-To: <AS4PR04MB93628A4762726CC1C8E7E664FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221204400.3701054-1-samagazaryan@google.com>
 <20261221204400.3701054-3-samagazaryan@google.com> <AS4PR04MB93628A4762726CC1C8E7E664FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229212819.1448882-1-samagazaryan@google.com>
Subject: Re: [PATCH 2/2] i3c: master: Guard against NULL cur_master in sysfs
From: Sam Agazaryan <samagazaryan@google.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026 at 05:34:22AM +0000, Lakshay Piplani wrote:
> Hi Sam,
>
> The NULL cur_master checks in current_master_show() and
> hotjoin_show() are already addressed in patch 1 of my v24
> series posted on December 18, which received Frank's
> Reviewed-by:
>
> https://lore.kernel.org/linux-i3c/20261218065004.3915317-2-lakshay.piplani@nxp.com/
>
> Could we build on this patch for the additional hotjoin_store()
> locking and bus initialization changes?

Hi Lakshay,

Sorry I missed patch 1 of your v24 series. Yes, happy to drop the
current_master_show() and hotjoin_show() hunks and build the
hotjoin_store() locking and i3c_master_bus_init() check on top of your
patch once it lands, or keep patch 1 for drivers/i3c/hub.c independent
and send the remaining master.c hardening as a follow-up.

Have you had a chance to look at or test patch 1 on your NXP hub
hardware? That one fixes the underlying hub.c cur_master initialization
and parent-bus DAA use-after-free on controller->this.

Thanks,
Sam
