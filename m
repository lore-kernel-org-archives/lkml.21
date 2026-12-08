Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746513;
	b=Z66Af+7aAaSn9G3QdBnod6Rvf1+FdTpEYwMwsgfnotlT+4qQMr6A1jgdqbKhXcWGZi+F
	 3Tb4AdMhnJfa+4U5Rb+Wc1TuO5+yx67ZnZ5TnnamhKUEeLadjkK5qYAuILNmXpwKVo503
	 jj4rn1GzuXvmbt4JuT5i76zYiVniqXD+UfDipLlBPHeh+y4cDYRM+U9O54AHatGYDfnv/
	 CYp71eD0ZhxaytJhWTRl1GRv0hvaeGqhT9hKYybAosZfpkE+MX6DcIWlL0xZKGDjrR0Ux
	 yrE3K0ap9soA7vZRzGzWPux1l/ltugdQJmp8AfXZhGhsxk7Qs9N6nE+FXpXxnjSjp5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AxE8jApA3UO+H00wEJV1EmXpwkTW/d8XJP5tYtgsLK0=;
	b=vID0hTUyKA96AhCJEcYPGDDNCP3DEyyBVJmLkny88teMPpURtwyx4FhoTQ85FZ0LYxRo
	 FCNofcrwTFxyjKA9ALTIV9ybMzWdXGMdjT7C1qwPfyp2xMpwbf8iSkKsW9m2/RXvgHXmC
	 iP12bl60mEtmmFga6ecjrzPWgbr1IPczGb/5VblxK8SnIHF8GV3mSjCv1H1iFV4MgJVHI
	 j9+OLrbqMsVlfN7V8cqShtx3talb5m1McWo+TYvEI/mJ5HXmkMYzF7b/EehcNvvqKeIYM
	 W+csGrvJlsNkUPpbnPA0wfEvoaWYPSryblt4rwswIWHe9P7cvHL2p3S+lZThUoS49Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=fHFh5NPk;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1051D606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1051D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=fHFh5NPk
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862a19300b7so5027a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796746512; x=1797351312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AxE8jApA3UO+H00wEJV1EmXpwkTW/d8XJP5tYtgsLK0=;
        b=fHFh5NPkhHVNOqc80vZebY/l9Gt0jHldescw1MqZlE8PMujQOakRKeotyT4+JDMvk8
         kVs2TTgM4klRh4wY+NYpJkxGy9EpM/fgUHZgRqjil3mjZBgRPNPf2MYpmMV5f3/dZt6z
         Zc8YnC2XmRIbzzauJGf4ZuDU870SZBq/H95I9b1ajQrqUoklSNPTYtt4wSy/y2ZwvBRz
         FC2/RIrpCw+4KT404GoAeizsa+iqlu5bpzaQm8A//Tj86clY3bzKxaML0TxUgmTsW+62
         r9hTW3wLZOXI4hiQppxxmVFdO2mPcc0MtQVnsq/SHuJo5qeAQitKT/4pN95AovUIrB/q
         gd0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746512; x=1797351312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AxE8jApA3UO+H00wEJV1EmXpwkTW/d8XJP5tYtgsLK0=;
        b=CEIjET7iZk3oe4MZd07eDzSWlTci5iulK/2qcih/jxJCemGGmK2Vzru1UtNa0XIPTn
         MiY+2dtpkP+4Vnzw91OVA3T5OTmqJFepiuHsxXBieCKv8IMBeXcZhCUgdM83TcWPxPTK
         SN6grsoy57e4x4zsHL2cCIQIbqjixXLOIIHuktdVjSW7e7OW9VTZaqgiVs2T9O7J9BEp
         rIB+CDbAVyDIs3SarMh8yIdPb9eIe4+3P4aHNZB3OdLxtsOP7saP9H4clcmuG/xm34xE
         AulB2SEdTb5Rq7q3M64DbxEj0CVxCQ/G4BhQhmsmSC/HP49HA+hY7U96h9EWAnbvEuME
         7JKw==
X-Forwarded-Encrypted: i=1; AL+hErGmBn+oCkfN6SrwrP9zS9ZANEMvrRTS78AaCUxt6kXrnNH4K3m+cIuAMdFnq81TDD8NI8hiH+5+uMt6Lo0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JkVld24cEwfZ4f5dAv+keHYeDNgUHagFSWaoqym+7cAsUaYEW
	lb4rxsmH6I4tWvPVNT4xBNENHDUXlFMrq4vXP2Bog6U6OphQOEBk4dEoqCGlbUrY6j4=
X-Gm-Gg: AZFdTZeQBhzdFSmFap+1/H1/hOL9mZ5XVcktp/4ldOpOAtEyGoE2UtZ70Ho2TW647z+
	TTZjoYKxVCJNPo0V38V8belpmOnKEP6WcK/nNUr3oPrFN+eSS1IVEWTeuMcqEnA7u2zKGyoeG1W
	JkTsyZjTXidoGANMzhfOkaT/sPcLkD81qhY0PbBNJDxPbBy6VTOAe/OfMN2bY731i1eooChK9Tn
	sPuCb7PJ3I2pyWF8WLpit7P2yi4DcOPX7bSg7cnR2jVxjJ9p7GxW+n0FyfTDkUdb310EsuaiJ7N
	CicCqKu/7xk243cuMBMqabAGC6bd+pVKpCD8mnzm7cW8kasfefC6W7C2FBFDvU63+BTRsNBRSR3
	IoqaYDe3KeIUNycyTKMPJyyxSbFb2X2thPjPr1/yTKzogzJj9tlmarDgMnGH8hPmq3d2/Y3gacn
	TEm1u3IP4760YtCT8cYCAoWoTvm/62qBQblNQ7tjVteea0BpN3f4S1or856F65rz57+L5EOgFl+
	30YOsBWbt+rOjP61cjJZoChTf5eU63WQ4teNwX5nhLQwNaRNLwI8IEZNthn0z+vDIIeoJTROIHT
	a6QfJpJFIvCEfOOcmhEpHJ3I8QZux1lT7BDbXpNpPKCKMmqFvKXQtR+Pa3Le8tb3vYVcrxRS
X-Received: by 2002:a05:6820:c602:10b0:6e4:1587:d2b9 with SMTP id 006d021491bc7-71c299e746emr49517eaf.35.1796746511889;
        Tue, 08 Dec 2026 08:15:11 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8312e24sm14329943a34.17.2026.12.08.08.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:15:11 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Qing Ming <a0yami@mailbox.org>
Cc: trondmy@kernel.org,
	anna@kernel.org,
	olga.kornievskaia@gmail.com,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nfs4: only remove switch members in nfs4_test_session_trunk
Date: Tue,  8 Dec 2026 11:15:09 -0500
Message-ID: <20261208161509.621435-1-ben.coddington@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208132521.1098556-1-a0yami@mailbox.org>
References: <20261208132521.1098556-1-a0yami@mailbox.org>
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

On 8 Dec 2026, at 8:25, Qing Ming wrote:

> A malicious or compromised NFSv4.1 pNFS flexfile server can serve
> layouts that name 2 data server devices with overlapping but
> non-identical address sets.

I don't think this one needs a malicious server.  Two ff devices with
overlapping multipath address sets will do it, as long as the trunking
test then fails for anything other than DELAY (a connect timeout, a
server-owner mismatch).  I'd drop the threat model from the changelog
and just call it a race between concurrent DS connects to the same
nfs_client.

Leading with "a malicious server" tends to end the review before it
starts.  The client trusts the server it mounted -- a malicious server
can already hand you whatever data it likes, hang every process that
touches the mount, or wedge state recovery, so "it can also crash the
client" doesn't move anyone.  A race that a normal multihomed setup
can hit on a flaky network is a much easier sell, and it's the more
accurate description anyway.

> +	else if (status != -NFS4ERR_DELAY &&
> +			rpc_clnt_xprt_switch_has_addr(clnt,
> +				(struct sockaddr *)&xprt->addr) &&
> +			!list_empty(&xprt->xprt_switch))

rpc_clnt_xprt_switch_has_addr() is the wrong test here.  The only time
the tested xprt is already in the switch is when we're probing an
offlined member, and there has_addr() is always true.  I think testing
xprt's membership in place of has_addr() fixes it without the extra
condition.

Ben
