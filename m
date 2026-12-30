Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651667;
	b=n9vCJi6CIGiVHVp51GU/Hy4T2r7JuobVck1OGh90lwDjOE9ehTNXI6Z670z6TjwXgddM
	 iZpVw4DRDneVja9oqRA57uLXMxiFGwpxmCjkN76LD1CghrcCEbxUIjTa47PY1TMu3c8yf
	 LHEgtVksLPBQ6yzW5/wJBtlSMDapyI7Zz4dg3go32fyuOKwu3qfMXWwlZK7gChw2kJkiF
	 VDc8dp2oUyYbv49IcruIBBrEUggholb8SA6sp2ZMIECKiEJ/dQdSGaAouG0zJ0C0v1YD0
	 iQ25n4FZHqixOjtuI5kVnL7XhdI5ecFImfEIhpIhLi6FpaX9I4S7VK381YDjrKm5E/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
	b=3FrNmzdYlxwa2NwnyEOC4lKftnr1V9N/xbgYy6J/mcCEstHNDiIbw0GixebfViQ82lud
	 GBVIcLcsZutPEt172UvKvUhHoKABbSsiYLyCdCe9/I/jphOzc4j4+6mkoRpNXdkOgNYbJ
	 WEKZPNOacWS3JTPlWQyDzSSForm0RP2UDN30YYcVqMk9jiw0ximLs+88HlpmnAbYgQLo/
	 S3QnJFKeORthHOUr98YRO7JwN/Yxuf0uL61DMO0mRY5wfWQ0D5clVATUYljOjx87maoQU
	 sONfUOk6uvDfeCP4MUE0dnDMc6RVrE7PcEjVbQ5SzxLeRRsyw3dOEdfj7xtOtnWZe8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Hvx3NA;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8AE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Hvx3NA
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso4848618b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651666; x=1799256466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
        b=Y8Hvx3NAgb++be91UDdahV/dovzlRcZoR2w+5MTE//AXU4q5EScDv6sh+3IKaDsq9M
         uiWJO+cEHw9NlGAZXDrLOndGLwwf3RMlH6yktpHXD0SLJ2kV9Ez+BxVYEHoDWfqJXGOa
         JuqJjzFkcUm5GmNNK23w3uYCm3M8q33m8jMgkYLf6sSy0dYecm8MaWRTZIrp62KGPXjq
         tThObFtRZyQfT+e+9t9GV8Kh0jvy2YHXZGVHoyejRfc3B/F3mFN1uC7CctfURYYD2TFZ
         ozMBjQ6wmIYYfrhjmgrjM2Wo7brKysp0qI//uxVAt324zTcO8kcPFE/8OGiPqIv9wM3j
         5ULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651666; x=1799256466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
        b=azTJ2DI7QgqSbvlU1OXEhdSdan2+jTS5iCGr+sxMO9x5R8PA0RHcF7mTeH8DeS3diG
         B3/ggbN4IQD4smq69e9ycNql3SHaW9ZdyEY+QYVCGMSLPBlRQCdpuwJV4q/8G7/JslT0
         V3qz6rd5XbyIZtnHTGOleApmkdqYj4THW0exp/SpbHiQWJZElOyzIcXwAPrlvhsXrzyA
         TyPPXIS18XmOnQEJWYW6gENw2jRiNaS03vC2HzZ3bStmyEwTluUAB9SHbJjkdbGGGPx3
         Lu3Ly9ufj586ZEzthv8p5ZgcsNl7PlsY3mNFIMXaJjPlmBL6dLK4tfqU/Bqn1yM4OcBQ
         kQRA==
X-Forwarded-Encrypted: i=1; AL+hErEqTUoBXPEpQgxj5tHnl8hR0guyeDHa5K99orXw8u73ZeHXb+KTELkYgD+j4UVCpAlKudcO3q83umOOisM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzVmcWjn7D3bBOtVrO50V5DoVzHngTPZeH+fX49aFGLQqHErkK
	mfG6ldS2Swof0pasIeGRAvziC20krhKMpS1rLx8Bl5UbsO4t+pd43/TH
X-Gm-Gg: AZFdTZerjE/7a14d2IdCNbSgvhGLwOCTm+5EODGOT2tH2dFAq7Ng6WNy4tC+0JZuW/I
	FrxWJ0eh7RWFce/6Z9RJJl2XPadFD45jF716DhvxmgY+2NJ1/8Aj5YJPQ8uKavcnxJcwbbGzyfr
	Oakn+4nZVja/fDcvquBisRGOyymo3TzFuYqQwnqnzBQJ2VFGw8yz4gIvDiOLodIOMahNYlfg5Vd
	6nw85kGiBBsDPe+H/auh4H3kU/FbBoYBBn/8LnSh+3OFzDo+QlU0xlJ3W4VOfIc+ECmCb4ZCkhm
	c7Bx735urPujIGPQAtSa1QkzC4wC77rp4UNjGDCQpH+dfW3T4p8jZH458XoVonn3BS3GlnSgxu5
	y3xJZOvuChSQKT+epE5uAqZTSp1cCEIpcspqlH5W52cAeEibVHIBUBhjC2zbg/e/+XQdmvKLGI7
	tPx4Z631Pyptt6iqBH67XWY7+9zXkA9Wzz63Y25xlA8OCij8Yo5CqybNRRgrzcUGYYpQfD8nTXD
	RaijX4GNBIPWaISuJrxzVJuUBBSBp/m+zrIR8ywjBYyXieTIOxCCsMRMZsfPe3h1O6t27g38QP6
	t9uhQ6vr85BCH2MU+4qdU2W/IFORZRiKgRoG+4oIX9W6B7ymYjXES9lEgMdUxyBehb5AOu5lXQ=
	=
X-Received: by 2002:a05:6a00:2e15:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8f274e26772mr21632774b3a.51.1798651665892;
        Wed, 30 Dec 2026 09:27:45 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0f5csm23784993b3a.57.2026.12.30.09.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:27:45 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: Re: [PATCH net 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Wed, 30 Dec 2026 17:27:38 +0000
Message-ID: <20261230172738.26542-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179864434605.2435140.6438205901320207074@kernel.org>
References: <20261227172253.4105668-1-w453y.me@gmail.com> <20261227172253.4105668-2-w453y.me@gmail.com> <179864434605.2435140.6438205901320207074@kernel.org>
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

On Wed, 30 Dec 2026 15:25:46 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can SEND_SHUTDOWN be set here on a socket that is still open and usable?

Right, it can on a one-to-many socket which is not listening: shutdown()
returns ENOTCONN, but sets the flag. v2 only checks it on TCP-style
sockets, and has a test for this case, which fails with v1.

> [Severity: Medium]
> What happens in SHUTDOWN_RECEIVED if the GFP_ATOMIC allocation in
> sctp_make_shutdown() fails here?

The association stays in SHUTDOWN_RECEIVED, where it went back to
ESTABLISHED before. It's not worse, so I left it as it is.

> This is a pre-existing issue

I'll look at these two separately, after this one.

The comments on the selftest are fixed in v2.

pw-bot: cr
