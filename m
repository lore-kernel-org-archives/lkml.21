Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838784;
	b=BbrM3bbEnUcJCQsrOa7knCEOytTAutXVXZYO82s+1CvhZzan9vzn8AEnKHVEj8TROAVd
	 VmF74P03ImxHJrx3gP5HHssnIiTMkoWyOi7zLBQtt651xCI44l0j9tNUSemE7sPvbSVBb
	 OA0grjc0EOQOPXoWSghRnIDkx18mD4H2U67xzeTC5oFBPPjb4ZExgT8kv9upe5RY0fFli
	 Kg84SL52TViiaqcuR/vU/mGUcMOveriwEFNyIFxPqd9li0Ekcj4ZG8rzns3+4R0gHEikm
	 rfyYNBeEg9mxeoO4uVYolMXUS5PS/D1zT7JLwTHrXPeZFhhz75AwqL5qaoSFBIQZE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NG0GRJ+XYfTvGww8Ov3Nt3IEN93JkwGM98/RQfQl/vs=;
	b=vAg3UkuQrv9ThEjACqlvzam1Fi59mFq3lvAGLp1JS/kTNxT6uiI2Pa44ld9OEYaWY8Gs
	 Gnlg5uVbMHnxK+ccajNiTgikqsHa2rzeqr+IhwrRYzaVyIoAP9pk3FuCdhuItCnSDaFG5
	 NT9FYMFl23B+wLLfHQlWzny3ti4LTwXTM0ET7aHHiW+h2ghCew+g5rj15gMtDg7ZwYuK7
	 7upmPeB5PYVb1aN0Xhngqm2gKhA3p8QW3W+Xvtsg1E+TpyocqJLxbcHQ56CJNbhPqodt0
	 qQ15iW0KivczfuILp5+/CEVEmomNLN3XYZvCZr/EbPRky21Dj8e4GNsYmCfkQZjtHPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9X+X6+Z;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5BC606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9X+X6+Z
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so991343f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838783; x=1797443583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NG0GRJ+XYfTvGww8Ov3Nt3IEN93JkwGM98/RQfQl/vs=;
        b=R9X+X6+ZBB/btJU5Gzw/ngt9BIt6LLZQt7n3WBByFcxE0U33jdkex6oVKv/DRWumQK
         qYOVo/92es2BEfF10Maj4DrnXvIAmM1xH+OGRB02YtHUBv+tG3ldXesrlPG1r5YmjyAu
         CEjmMj/KuitlpSWNVuR6n3+hh/w7O9HlQoEEXbxOOuHTTtRHxRihm3xDUfCD6OfNQQWW
         L3TC5eDnZ2XLaQvGkDdny8LxRtchT+XSqML+waP94sbkuaOkpuQTCPrlRg5fGi3o5P90
         WNK6w3B/HyvoM0ppxbUTwDMsTujorQPMe7OkdI+PYL+UVQWpiVy7bEcgmiMGKyGMZokP
         SY+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838783; x=1797443583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NG0GRJ+XYfTvGww8Ov3Nt3IEN93JkwGM98/RQfQl/vs=;
        b=FYqBB6q9+viDgUwXRixdDR7mnjfjJwm4trFNVbXZE0PwcVM70t6ty27FJerVimsyYo
         UBlOMDViLwNclV3NmhKSQM57T02htbjnvGp+E3x8PK5sXyKuC1GERv6rLf3tjAEgg0jg
         W4j9hjkgQK6NmSTIwndT0Od16wH91jO69ULD86ioJ8N7f5s2hGbeZsj3VAYOfoHT+KYI
         C1AqPWnZyd8B+cQ6NJ1TFgijJmaejuWoczPziALHLiSv+JwaxV6d7d5sPfyd4XiZ3Iet
         R9x/TKb8CmX8domKg9ud/T48GcZkY+MqP4YDqEPbuliddPGYQQJcdgWhV/R63EBvwqm9
         mnOw==
X-Forwarded-Encrypted: i=1; AL+hErGlZ88OLmcyA7o1//17kHMY2M+ynTwvtisego1JA9wWwMephVF1P6KCJ4jsTPyTO71RSfvPy/Fgns4LD/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qkr0tilyssYelyVllls+SBV2Jch5H5TLeP/qYj/j+iwnL/hV9
	h+M5lKt5gkKNgyHF0fdXAdLGhUiT/fMh7f4hqC7PiyE6zE/odkLCW0T9w8/Q7yQ4bw4=
X-Gm-Gg: AZFdTZc+Ju7J9ApkrDXlLYQ1ASqfnsbz66Fcl3qfFACCt/ZaEj/6YKWs7Ka6yzbGYu2
	/5mIfSWfSADmJTFxKRAq7A940SJTLiDpTIsFQR7jb52N8REbLzvs3/VYcvcESSlYOxF138YhdGT
	NYpRed3ysl+R8P3uca+Pp9ellKK6NHPTUAb5l10rToDsND1Zul3tyIQtzW8a5lu0dmYF/6jmNZ3
	pW1kDXOenSoKBZHgMWlcv3DD/Sf0E+EwpOUdKPSz5VMSs7IMGOgEuRiHsPoI4SWcbeTr1XkQxD+
	jz1SaPrbhkCvYyqoGhC/ji1woiH0xrIlzzwnSvkcda92mpHhEVITIxReAJilyuufSvDbrImvkcg
	A3C0J+dF4XEH/47iK377Dlkz/Oe+koDsGC59SM53Ns24wV8RiM0soDjCfjlNLgDPs7qn4Cs4jNk
	Cb9iauQuFOUvQCdtNQErUwBf3e268O++Ne5xWIiy0gZzBZ3Ioqt5tSU7PjhaVOFLgf3/c+KlUl9
	7xG+NV+Om1zqqEWNrxV5MzRyBHYFj87ee/N3bzsgHLCSbcASn7rB09fPDhAyTKPZwE19xGPzN4n
	KJ2RJoiIT7WLxORB7bSuI6mn9vhL28YYEEeSLMfIwYoPxmOrjnCx2ET0JcNCXm4xOgx6hVslkbV
	VRmR9Fsa3it3JR5a1OIHiRrhlDNCGXYvhUFbt9oOMQBKvt9gk4wPLb0QV3fCo6VNEj/ys3VNMiC
	Bu7VC41Vlzg7VE
X-Received: by 2002:a05:600c:630f:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bc0ed4822cmr64234915e9.27.1796838782811;
        Wed, 09 Dec 2026 09:53:02 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff5277sm3496775e9.15.2026.12.09.09.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:53:02 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Jon Mason <jdmason@kudzu.us>,
	Allen Hubbe <allenbh@gmail.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Wed,  9 Dec 2026 20:52:53 +0300
Message-Id: <20261209175253.12896-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com> <axa_BkalxhmrR1nb@z790sl> <41bfe971-aed9-4147-be1d-22c33b8c9f82@intel.com> <aximxIOHIYGYMAWw@z790sl> <568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com>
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

On 12/9/26 8:25 AM, Dave Jiang wrote:
> Oguzhan, if you agree with this direction, feel free to take the
> concept or patches and continue with it to upstream. Thanks!

Thanks Dave and Koichiro for your valuable comments and guidance. One
link work with the VERSION read-back looks right to me. Please consider
my RFC withdrawn; I'll work on this.

I'll test the POC on qemu-ntb on top of v4, including one end running v4
without the POC, and if that looks good, post it on top of Koichiro's v4
unless he would rather fold it into a v5. I don't have NTB hardware, so
tests of the read-back on real devices would help a lot.

Koichiro, separately I have a fix for a use-after-free of the MW buffer
through qp->remote_rx_info. It points into that buffer, and
ntb_transport_tx_free_entry() reads it without a lock from ntb_netdev's
xmit, TX completion and tx_timer. When the link drops without a QP
link-down message, the link-down cleanup frees the MW in ntb_free_mw()
while one of those can still be reading it. 13/15 clears the pointer,
but a reader that loaded it just before can still read the buffer
after it is freed. The fix goes on top of your 12/15 and 13/15. Would
you like to take it into a v5, or should I post it on its own on top of
v4?

Thanks,
Oguzhan
