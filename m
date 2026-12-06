Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541311;
	b=czef+SZ2AdOBPRbcVguNtoiFN58dlqdvuebyfm17sz1BEdWCdVMZUOE+XmHUWwdZvreU
	 jBOpLn7sLVsJ3NWRgyK8UfU1sfJhwoq2WU3gW8sX0JoY/K47d8fdI5SJZ9swHgfpeY+tG
	 et1dPB/R2kQvpuhhSTUXdMSawdPYbp19x9MkyllGt9SxEto4E2IYi0ekfE8fCdxfomQmL
	 F9Hvwyq2rHow0MqjZn7jCAxE6rLTaek1WNqDzboZYVZSnJaZSu13eFJpk1wfkYiIHqJHX
	 FPTBH3ntwSXZ+1+JEZwoKCxQ4GBZT7N4o8xyYyaezmInjDz0WAiM40WHOQUcZ5z7CAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=krkPukOkgNaN4F60op3UfTa4DX7y0CgkTDlTQgV4Oyo=;
	b=P+fBLowvVpuv6/OOt3rDAhQWDCeHe9ecrdctRDMYnIMYSBaWuT7DHiYAUlb0Q8FSrM2E
	 qf5TqCGiz/DGRIKB44Zs9bnnvzI2ODW7EiuaEH+e1FPi1mWatMX77N3/kP+Q3Jz4aTjTh
	 K2COpSUVMP6MqEIHBnxOimm5liSFEbGPpDqsuRHyJ5ZnbriIZM7DV4rjqNRKBXvFc4Uar
	 PnQ/v9DQ9dRmKbUW1aWA/4ZsM5xdL+CN+b0qwxa3B4LxZRfxZIPimpQQDbAtXbVUIy4wg
	 WCzIWNcAvDqAzcnh+JbYnjlUpkNJxaCXQfbJKADcSItcBNPlBBDvHDEMS2bvXbvrKmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFf7lVYu;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CEA606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CEA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFf7lVYu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so16957795e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541310; x=1797146110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krkPukOkgNaN4F60op3UfTa4DX7y0CgkTDlTQgV4Oyo=;
        b=xFf7lVYugRj7L8XtG46Tgf+WuEv1SLSIyXwLMvb8rB+eo698/+SfFVf2P4b4z0gZg0
         sOnIifphad+J35ODYWjT/Rz+UcM2t8lXnT0cHogULyHCMGCvVh1sV2OTHldHldkCaEzA
         Ad7NQXC7R2GqsUY5Kg/M+svb2YXwD4FiB/mAsl1fH0bhlillZ4QBTYrgkLRsWSMwk/c7
         FpQvVkFq82/aRgqB7p2GSjsx3wOmM8PYib7T4NjAoc84IOevWCaxIsz6SkdTDBYG48Jj
         k9wEADaPPfsB805GTVtCS5aOnHgIZdzzhDIRqAd5DERiPojHrH9h+nqxmn0Of15alQ7U
         Dg4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541310; x=1797146110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=krkPukOkgNaN4F60op3UfTa4DX7y0CgkTDlTQgV4Oyo=;
        b=fNmE+8TCneT45GEAhAsoPpQmvQLpdW1pZIkPDfeBmra3FBZRUkliYdU9A3tL7HNY6s
         8ng9MkAZoU1XhgoIwhQpUGbihWE4Llb6QtGhqDkqmDeyK/F7rxBuH1ktx49FdDc4grAM
         QYhrOtan9GDOvw0QXWpur3dgdGscI5trELuiwwNYK9uN4rsPQQqJ+A1S8t29BQkZQ8KN
         97smwmTzf6z0SbRd4BNXsUE9xLv7/YrJmH98koCIaXD5nPVNISmpQaYXSMPGxvnpAZxV
         zilRZoBrYNORFOuKZ/6qu1+00XMsIH0cGmY1xomQOZ5N0nyfrf+4bY2bQ6IB2OzQU3mN
         HxkA==
X-Forwarded-Encrypted: i=1; AL+hErH+7RaIFEghXBVlPytdPh3a6JR2RVwORMVxk86FzkGs+YBDudRvcV5l8MFTQfJZskiPsugE5BaMyrZW2w8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8C4hjHNp4jOJi0AkVqWHJtaSE9OFKp8aAKn8ip2c6ZCgvWLu/f
	oq1/06ybhr/Ei+HB2kJLVoEuR10VbZ8JSZDEwJEg2J/VxAe9V7xvlVNs
X-Gm-Gg: AZFdTZcDU4o/Ev2LRYyrTQDuvPBmVzEw8hb8YO/1DCz7La9mewB9Kv4dWA22gLWjTPF
	FzHiab9cNraTloYsfbnR7Gfft0JosoZ2aSudd0l51ZVx5V2I3kggaEybZn8vMBYkmDUJqRXzrf7
	/3C1GHfbPMArwMHhzKY3m12K6pCNxaG+R1RgTv/UpIYoqib+VC3S6w6SKrMluYTTvirBwqiBYh3
	y4l042E/i0GXeFMgpCBDEYDfyCDRUY091/hLWF4xqoDm6IZu9Nn7N0pp2mDIYg4DhNGLl9DMwMH
	Sp+VTg/787lzpnZMKquzf5FtnnXhWoJF/RSaWUp4ofKqjqn5hU0Ttbk3QGQD5440aeRGq+8Rp2/
	rtR9KTrlNmkt1/7cyQcTLrDhldbViqBmu65+NF9h3BOxU6D9ynWjQQt3ASr6gEqOR/8ItFodNrq
	RruFyF0Oz9lmOGzf/IYats3ndiIEH/hovWr5UPWm5NcBoQXYn5ckWD58jvWDhejltRlJTQzcR8g
	z/YbW6xIqjpHjuUlrn5I8bLiIz3if1YgFE6vDDQ+fKQch9YThdHjKisla2A0Y5hEoeuEYrA/QRv
	eEj4ZpUDzjM/ZFwcjK7MS6eSBhvshLXibqRG0MW5hBbF5rs43lUZyfQF7SQyAqZrCk7iC3RXD64
	TwgtvAzJ2FbknXAEGxtwpMH8MfCUC6LTa81ctT6Ie3ehTM1e80YF0v0xbthBv0VzK2eYZZYONPh
	/oRMbx6rm8fV8X
X-Received: by 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bbeb8c92b2mr133792125e9.24.1796541309925;
        Sat, 05 Dec 2026 23:15:09 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17d428asm109475935e9.4.2026.12.05.23.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:15:09 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Koichiro Den <den@valinux.co.jp>
Cc: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	fuyuanli <fuyuanli0722@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	Joey Zhang <joey.zhang@microchip.com>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Subject: Re: [PATCH v4 00/15] NTB: ntb_transport: Miscellaneous fixes
Date: Sun,  6 Dec 2026 10:15:01 +0300
Message-Id: <20261206071501.10871-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127020533.2481725-1-den@valinux.co.jp>
References: <20261127020533.2481725-1-den@valinux.co.jp>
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

On Fri, Nov 27, 2026 at 11:05:18AM +0900, Koichiro Den wrote:
> This series attempts to fix miscellaneous issues in ntb_transport.

Tested on x86_64/KVM: two guests joined by an emulated NTB device
(qemu-ntb [1]), ntb_netdev over ntb_transport, use_dma=0 and 1,
ntb-next 0aa2e6bc39f1 with KASAN and lockdep.

Without the series I hit (matched to the patches by their changelogs;
the leak and the transport-context use-after-free under patch 15 also
checked with patches 1-14 only):
- patch 1: debugfs "already exists" on rebind
- patch 4: the link_work/link_cleanup deadlock (lockdep + hung task)
- patch 10: KASAN in ntb_transport_rxc_db() during unbind
- patch 13, step 3-(B): KASAN in ntb_qp_link_down_reset()
- patch 15: KASAN in ntb_transport_tx_free_entry() (via the DMA
  completion callback), an RX skb leak (below), and a use-after-free
  of the transport context in ntb_transport_link_cleanup_work()
  during rmmod

The leak: unbinding ntb_transport while ntb_netdev is bound logs
"Freeing item from non-empty rx_pend_q" 100 times per unbind.
ntb_transport_free() frees the queues before ntb_bus_remove() removes
ntb_netdev, and ntb_transport_free_queue() frees the entries but not
the skbs ntb_netdev posted, so ntb_netdev cannot take them back with
ntb_transport_rx_remove(). SUnreclaim on that side went from 39 MB
before the first unbind to 589 MB after 41, about 13 MB per unbind.
With patches 1-14 it still grows (39 MB to 309 MB after 19 unbinds);
with patch 15 it does not. This is not in the patch 15 changelog;
maybe worth a line.

With the series:
- patch 1 test and step 3-(B): pass, 11 of 11 runs for 3-(B)
- unbind under load: 100 rounds with use_dma=0 (SUnreclaim stays
  between 61 and 72 MB), 667 with use_dma=1 (in 10 runs; 3 of them
  stopped early on the link-up race below, 2 on a stall of the test
  script that has since been fixed)
- load/unload churn: 150 rounds with use_dma=0, 100 with use_dma=1
- no KASAN, lockdep or hung task report in any of these runs

While testing I also hit an older race, not caused by this series: the
link sometimes does not come up after both sides load ntb_transport,
when the link cleanup queued at probe time runs after the peer's
link-up. I am handling it separately, details and an RFC in [3].

Tests and the failure reports: [2]

[1] https://github.com/oguzhankynk/qemu-ntb
[2] https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md
[3] https://lore.kernel.org/r/20261206070959.8519-1-kaynak.oguzhan0@gmail.com/

Tested-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
