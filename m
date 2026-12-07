Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655397;
	b=vqD5egpOKueFwDr3luAg98sGe2KVRrksOZXSd4gM8FDIlgmBodzRDwkARrZre2nC18UZ
	 qaivagLy+76bFZplTtVCS1G5yFcKG3O7/EzZHI9Axcs+fDxAcqCrz9Q4D35Kuec8hMkbq
	 qudjKZGIwncPn1jIDMO1va9K+voKY78VUIAkK9S58ySAVIq2pOcTbkwab9BhInXy29AoV
	 kwzoirKqRUUNNHCqnV+Remzh44Rkvc5UFrsMTRDGIoC7XGPQIZF27N4LWlErNVOTXL0Gj
	 lzw5nkldOhV/lPjSsJgVgqePSpuAhGzrLEGwqv1l+8eIu691/2dU0TnQLbetM0z/IXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AK7qNycamRUTge3tox2QapDMPZJ5Fd9eJpJZ5Ck5GeA=;
	b=TQFsSWwwSdrOy7wfUbHxzgdb30ZBE1vcAvh30wXSJKpMUajdpqknV911GPOg1pcys9Iw
	 Dkt6OICuzUR9+axMSRVsRNWsQIm64FlI2/9B/wN7a7XUqnyJOH5w5090fOfBXnJJJHLiV
	 IjlutAO284fnaWobW5hNkrinUFNo0Ug+xSflq9T8XKUn6fjB1u9rxrjSZfgnNIvf3J+Ns
	 RqY/QFU1f4864NCAiIlESqnXGsdSH0Eo43lcO+1WOWTHYDsuLpLFkrsFv3t2r4QbRmoPw
	 ny+7LCo0PUgKbmFlGxR5/E9HhaXHYzEPKT0A2SVQ0xDFBKvAn6OvF9F7LOk4jAVIj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVmVwivI;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADE0606A69A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADE0606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVmVwivI
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce14f6ba48bso203340a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655393; x=1797260193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AK7qNycamRUTge3tox2QapDMPZJ5Fd9eJpJZ5Ck5GeA=;
        b=iVmVwivIY0zwl0XQQBpO8cmGRPrumVC0iMgKHel2FReniT9++hhD13DJAcQ2Fa8Xj4
         8Wan1cw663y956lsEyS7VMSwnVmPUeSkdsqOJonUfJ9r6G089dqVjC1tg2Ycgpn2SOYO
         f/l1sa9HavZS/VbmtWKOrk1csc2VBFArcfJgPziZJkSdqZ+8r6es6dRtdZEgRnGIMegH
         /+5Pm/0/tJl7W3evbrG1L/MO15EVY2yzhnbW7/Qsg2p2cJcO6XGj5xyKbCN1LPbGAcIr
         nP8fCdkoOPZXMxEaB4ZZdox2G7dOgoznax1C7hTmFhEyenJ9CaBgz38fodpbYzcsyqMh
         W5MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655393; x=1797260193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AK7qNycamRUTge3tox2QapDMPZJ5Fd9eJpJZ5Ck5GeA=;
        b=kxVRk12uX/wzQ9z3BtIpfUTpcw/GAQaijdmbN7z01iaG+Ge2drvdyJDyu6qZ1/vrgf
         Xjv6GRIvcMtqCREcuo7Ss1ykE9Im4BoHL4iI5Y9aGJmEQFnMnOa4neu5pn4HraPtfzQL
         DcvwgqnMeMMoxCHleJKQCkCyPeO59siXLu5wVdjAvJaEBQAQtYDf0xFrA5WN1VPgXk3T
         SoqRalRmdSYe1s4B+zGr7WStjFBGSEbTdmZgfVezEMesekmck3aXTmfZ2HjEjpQlvH55
         s7hIjokrYOoGCAXNt0Y+wbaRY6mQMlO6fvpamvtXekobjQ+XhPJgdJwL1jQLmbMI5UvH
         sdsg==
X-Forwarded-Encrypted: i=1; AL+hErGmxGpaqIkyNJq/gxv6454UbKEveDHRYvm6dobNfugGDGNO0cUHqN1Rb0EDIJ9NCzeAdokr26cbSEnOJws=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rwkEqQXmwMJP5J7ujo79foAg6JUzidJMN/GjdAq9fgkknkY72
	9GREQnV0GoLZs4mPAN2yft37fJi+z06WnBrP2hKeGcvD8l/gYltwhUDp
X-Gm-Gg: AZFdTZePm9IWJkhCbGPOfi8D+oAlGI8LE2/McAN9byNY5U/3gE+NeuZwaWxe/lnpIaR
	TZHGf8PeSmCC3MzsBHMDmB9062gBGgU1wpVuYKyH29X4teVZoAsAby/DZebuWKXWZppvVtBOVxr
	cMkNG29ORZVzICEDR4cKJqdNJ7WFi6poYjY69EAzUuLLKhpYcta9ti3QSj8rWVhDdweqj72eGvI
	a7fDmuIXZJWbeLYU0phz1wEGVVBHdYE5W/z8bc+pCWIm/dwj8/LfnrXLgfjkgPsMua3ibYMcGUX
	uWQQvXoims9B0/OcnsAK8+fOxdTyZrRuz65tbECjdEfrrgzzuWBQqhBFF99q9/SdkmsN+RpjsVm
	zlEFnGxtmvvMtMUXENioGJG2Ru+KPJtTIANRjDyRz6lL79d0Iw4sR9SCr+WznrCHkIn7BfMMkGq
	qVLvGV+PfXQzi1N2xantzPcHkewEhrh5X0bq3rwjFJ7zeXP+8Tc3tEDkZEY8dIF4swrWeBD9YLJ
	JgNzkvrbyrAbNPAbdmXiHmrusTWhITEC5Fjr/FJ4da5wLTOW3MZMNVkiGdQk9XXaF5Q5qNLKjHv
	+CQi6u052TTCFYJSjxdnTeLqyg==
X-Received: by 2002:a05:6a00:909b:b0:89f:b415:5f0f with SMTP id d2e1a72fcca58-8de2e9c4463mr9880505b3a.50.1796655392572;
        Mon, 07 Dec 2026 06:56:32 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:a53:3a01::663])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm6253602b3a.12.2026.12.07.06.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:56:32 -0800 (PST)
From: W A <waautomata@gmail.com>
To: linux-btrfs@vger.kernel.org,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: Dongjiang Zhu <zhudongjiang@fygo.io>,
	David Sterba <dsterba@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] btrfs: zoned: btrfs_commit_transaction() aborts with -EAGAIN (-11) when active zones are exhausted
Date: Mon,  7 Dec 2026 22:55:44 +0800
Message-ID: <20261207145544.21051-1-waautomata@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <51050f1c-5677-4ca4-afaf-ece6d887397b@wdc.com>
References: <20261206161017.50644-1-waautomata@gmail.com> <51050f1c-5677-4ca4-afaf-ece6d887397b@wdc.com>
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

(Resending because linux-btrfs rejected the previous copy due to a
quoted To: header. Sorry for my mistakes.)

On Mon, Dec 07, 2026 at 09:18:03AM +0100, Johannes Thumshirn wrote:
> Hi these are known problems and Dongjiang Zhu and me have sent patches
> for this as well. Can you try Dongjiang's series at:
> https://lore.kernel.org/linux-btrfs/cover.1795600611.git.zhudongjiang@fygo.io/

Hi Johannes,

Thanks for pointing me to Dongjiang's v4 series! I applied all 4 patches
on top of v7.4-rc6 (9d6d8bdd5ad5) and tested them:

- QEMU/KVM: the minimal reproducer script from this report passed
  cleanly (12 rounds without -EAGAIN / forced read-only) with no dmesg
  errors or warnings.
- Production NAS: booted the patched kernel on the NAS with three 14TB
  HGST HC620 HM-SMR drives (including the previously affected drive).
  All zoned filesystems mounted rw and are running normally under
  ongoing writes, with active zones well below the device limit and no
  Btrfs errors in dmesg.

Many thanks to Dongjiang Zhu (CC'd) for the patches, and thank you for
the quick response! I will keep running this kernel on the NAS and
report back if any issue shows up.

Tested-by: W A <waautomata@gmail.com>

Best regards,
W A
