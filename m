Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945986;
	b=bFg5bkTnOtLgY/TzUVWAbjORaLInCsvArIHmH2wi1dcWpay6hxCZ90120GaQd9pJInyN
	 FfpTu9S6k8vWObya6gj3Vxr1Ord0clDzmBlHVNIZdVyue4K6bvsnIHLZrwE/u5F9/XtHQ
	 Ynh+/dnfVwPj7hYFou35ES+EVA1QKsx0sVIMX3dFKDmDvP37xo6i0D5n87tscnSaiHTpr
	 Rc164uNPwupN2Dcup3P+6++gBkpb+wn81toJM/u+lRe1NsX7hzEUIRvzPlk7Bh3Ht9pVO
	 cc/zNklN7MsOohLugdY0XqEZ15hyqCzJhK8arxeyMuuda5H8XVVpJzS7S8qTCchsEWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cbvXMLug7uPWHLuDHo9msuelEavHDmQ/HKu8DD3/J6I=;
	b=11nQOYr/vEywdF2th10N0EZlmmp0B3lCbGRHIymFWFrwXT5zuHhbvqKzhMSKDWJKteEY
	 VzpWy/3YhkxhaScqp2xsNdhW3XlqtDU8NmWrN2Py429m8k5TlfcRy8WOSwqtSPwhBeeTo
	 pB0X1w2X36+0RMRjxyzbLhOUytGniz+z3ICWPRhKke3EjIltLtGzYMq20UDF8CRGr6Jp1
	 gIs9aG4Oe2/m/zD9rqY4Do5HuKVzgm+jmh64vKQDwlkRJKX9u9kx9yxxa6dsCuUlTprXB
	 3wiA/3uA9rMhSCytJe6WlBVMfF+wFHOp8LDwBsdnuaB53DGKq9mNicivQf40kAq0QNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPxQ79sU;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C022606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C022606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPxQ79sU
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so481060f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945985; x=1798550785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbvXMLug7uPWHLuDHo9msuelEavHDmQ/HKu8DD3/J6I=;
        b=UPxQ79sUWRwCFM25S3mobz6VoEgvHzxEORSqhLgSgxy3ehcT7wkAWmOq2MSmCqstXz
         ciHWUno852uyUR6X4cVHtNjCVhWoRDd30R9hZ8P0rSTacD0a6J0Ky4RASa7ChNfOOM5i
         TOndOxP33Xwhk2xeuqDtMElpxp7wS+FPajz7shR5bEBgpHl+xv0w/LlDkHsOHky5+LYa
         Rt7jiV+8qKxsoJoBN2ZEeA9eImt23yg5IMFf9+0/Jc1anARpCfQingcLqwCOYOxE3v+Z
         If2/GsnUbaH4XL/POfPw6ZVvGb52uC7Wm5cAXxncp7xf/S/RG2S6FsQqMokE3UzGNZFu
         iEzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945985; x=1798550785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbvXMLug7uPWHLuDHo9msuelEavHDmQ/HKu8DD3/J6I=;
        b=19xLgJKdsXY3DsUziCeiIW+iJWhpk10/d+xmlrmdPRgz4eLPeCq0oqBiAosVJwK5Px
         PZhgd+pxw4Luv1/PQWLNzrJev37cMEbGodIRjAuDMvNlNJESeR0OEUB1bEcx1DmA+PhB
         LwFWh7eaHp3LGfr9BlhmmEK0Nrm8Y2Y4G0LTbzG5hwsOsyCrIcmKONLz+azoT36EO5mS
         u1PdY+sKsxhwn3q9l+/WFiBqkk8tLbXZHXvxnuXUvXPXd92u1yQLv5xnk0OmNls/2w0H
         lHkK7HlfReFmubsO6N3fgSoSgLCnc3AFUMomrFW2GXLIRsaQwZZrGcQTL6m53a51L88O
         D/wg==
X-Forwarded-Encrypted: i=1; AL+hErHYlC9YlFTCWLAlgQx0siDtqPcQ4Dv4kbyrsT3YAV9cr2eolipG1jW3uJaM3fWxyAuR2GzWWl+N055MFFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqfpSvT5mQEwu4HP6QluyRxhbSL6dJMdBVzBSKa/K/0YLF892K
	7lWKfrQXOKRxLMhJe6Y6UGZMPc0g7rSt+++uORY87sxAALw+bv4wwE/0
X-Gm-Gg: AZFdTZeIXUyvji+G38F0i32fiqlvnfHjvLeGKYP1UaBHGbo/rDfqvgqXuddnuUIqD4p
	WSGV/Xg4YohwGYO/StvU6pm/STUIwBEpvlwplMkYF7X5lZNa08R3Uc+pqkwp9lwd5CN1bToXvEu
	GdSGdy65jVWELLMt/94MatttFtlyHnasBeBGOgwh7gcRNkUqWIvA3SFq+u1hiFsqntb+3JOg6zv
	DpD2SfasdWAMjwhXCT/jVwusJCrQeJcx9vRfWOELifcZSqidF1Pv0UuoXUo7mZe3RM8jfmzxe1c
	qcgHwwLZX63Yi6VBcRKIax9FtVFeigXOr4q5wD+yK+2ex7KrQnXMPfvCbL+DHkEEa2uimm6cyok
	+fSaz53y97z52x4ABbo1RnDlqxVla9vqgD1q8uPjmmNqX7ZYS3idR2AQ5l5JzGptZu8KAO6MJig
	DkAQeYStK1xOvtt4V6MkhWQUuVYEhB0Go4zHSwSplOvt0nX3ve2piN8sC1LFifkijxlGVBHBzh2
	bfgB2l8KtLUqH2hMFRoMDfy6DKZEGHZhcOoxxNUT9+LEx6qKdRyGB290AtOikmeaVIAou9sYmUG
	+WkseXubGH/OM4t4urHeeCh81TOZOzuu1MvB/lMWORLV5HSFM5WJUJ6XH4fNyETC
X-Received: by 2002:a05:6000:2c05:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4effe7bd083mr3964082f8f.38.1797945984704;
        Tue, 22 Dec 2026 05:26:24 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm24700081f8f.20.2026.12.22.05.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:26:24 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: arend.vanspriel@broadcom.com,
	dev@deq.rocks
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	k@chaosmail.tech,
	sven@kernel.org,
	j@jannau.net,
	aditya.garg@linux.dev,
	me@dawidwrobel.com
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Date: Tue, 22 Dec 2026 14:25:56 +0100
Message-ID: <20261222132556.118349-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com>
References: <20261208122902.176043-1-dev@deq.rocks> <20261221171725.165203-1-igallaecus@gmail.com> <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com>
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

On 22/12/2026 10:35, Arend van Spriel wrote:
> Any iovar sent to the dongle which returns an error will show -52 error
> message. If you built with CONFIG_BRCMDBG you can set debug module
> parameter to 0x1000. It will show the BCME error value received from the
> dongle. That may give a clue what is going on. If retrying works it
> likely is some busy indication.

Hi Arend, hi Andre,

Thanks, that shows it. It is not a busy indication, it is BCME_NOTFOUND:

  brcmf_fil_iovar_data_set ifidx=2, name=awdl_opmode, len=28
  brcmf_fil_cmd_data Firmware error: BCME_NOTFOUND (-30)
  brcmf_awdl_set: AWDL awdl_opmode failed: -52

I think the driver is missing a step. As far as I can tell, awdl_opmode
looks up the peer to synchronize to in a table in the firmware. macOS
adds the peer there with awdl_advertisers before awdl_opmode, and v4
does not send that iovar. Without it a peer only gets into the table
if the firmware adds it from a received frame, and for one device here
it never does.

I added awdl_advertisers to the driver and proposed the five devices in
range in turn, first without it and then with it:

- Without it, that one device was rejected every time, more than 100
  times over three runs.
- With it, all 116 attempts were accepted, for all five devices.

With t2-drop using it normally, 95 of 95 awdl_opmode calls were accepted.
With plain v4, 139 of 198 were rejected in a run earlier today.

There is a second point: macOS passes awdl_opmode the peer it takes the
time from, and only awdl_election_tree gets the master. They are not
always the same, some devices here followed the master through another
peer.

With these changes the transfer also seemed much faster, but that is only
my impression, I have not measured it properly.

AirDrop still needs more testing with this: one photo arrived, but an
earlier attempt in the same run was cut off while the master was
changing, and I don't know why yet.

I made quick changes to the driver and to t2-drop with the help of AI.
They are only a rough proof of concept, not something to merge, but I
can send them if you want.

Regards,
Ignacio
