Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542388;
	b=Gftc4JksWj+K4IJ/QquolUhke559zV0WmmMlKwSCNEJ5OkdP78k4oBkzxfOprviXUuFu
	 qHXWidoLD+NhdQp5hYHpRSgqnHvCu95Wq0TUgLS2CxaFXTnMTjC8DszqZkqO/S9GT2PjW
	 EXjqvC0qizyKL0x8OxNhQ7mB4WWRRRlUhOVQGywcEVtsNJqW8rN7rLzB1CsjI1dPfiVnZ
	 kKHPGhHm2nZa7eeylEiRgMGlpYx020SIA/AgUaHtjIxYnFHgSeTIXOWmfVwlZNHwa8SKl
	 uYbYb9kjE58Tlz9oH9/XMQ9YidQpCpyYlMtn5gWCHToJPo1EtPjpqK7giCo47BLapvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WktHvTFi/RXWOrikfyceJSbN/osAYuHAMCxCEKb1TxI=;
	b=iOLveXR5JJSknv8X1Tc04qT0UoO1/S2/srvpKbnQgF8Z+EcCYuvpRRATXv8IaoGk6G4I
	 5htNNbevvOog8otQSNzbMtQjyXdpqqBEz8YPokSSjBZb7N/emzycWKRyAzu3+y+K1CRgg
	 XRO4DX+LwvxUDX2276AQWkiJTAn9lqmzvVrHM9x+EG7b7y3hSmB/LSmu9tuzdrmdy2UOo
	 vFSvOCUWZ6OTgZu7HzQcIo0LeULB/9YXZcSIcqIfJJUC9UiliXuZovVK//h7a9Fcz2rwO
	 UGHAD1ZGNJ3I6KYOwSmg+pQBW9dsC1qXdDsqMnjK92RN6XCImBBaYnDD22GovaCDxlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWF31A2p;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04687606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04687606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWF31A2p
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566eb60272so956640266b.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542386; x=1799147186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WktHvTFi/RXWOrikfyceJSbN/osAYuHAMCxCEKb1TxI=;
        b=sWF31A2p2vTJS7QrCnldbSet+G6C7vhq2qpCPS+R+W0tIMNq8PbbKiuqGxlCctnCwp
         rD9LGm6YEtLZA1Yb8j6NU/cwihoHnufVMNIa3hDQB6ssRHY/+2lW7mhlVvOTgTxcKVpW
         /MPdmfYJkwIjpLVhk4M9H1kF91L8rHfi04KXrC1/L2aNQOAYHsQjyvR6ll0DWBL1fWL5
         jVtEAooA71lXVIVW5wJFRd4ZAOCTaMnlAHe3/cNoTynHC8dJ7/nhVrxJ/2wW89EewyUT
         FwhOckdCNDByl3aD0V0nv/scdFq6tt/7RUT6QZLgAwz4fpDaruocDF1g+aeX/wFHCenJ
         9oYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542386; x=1799147186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WktHvTFi/RXWOrikfyceJSbN/osAYuHAMCxCEKb1TxI=;
        b=DvdGSx+LyxMbsCXBTCTV6jsRoZejmq+r5aoUSIFD+Mz+8oIPi1clctGeNt7sAWihnt
         H21WEOrrJrW8u3SlS8WtedfaPtJeDLnCKkYT/jVQ4rnFOskkqS28twhA+92VRez4xuow
         47NP0+Y1b/nLG4v0HohA/qeZsWHBPDTT5XepblOwBfOQi+WCVLMpR5nyuLrMhq7atzz+
         vA8SFKefWWoCoD1T0w/7jhB71q/4kjZO+S9qjinnqnzhadWTVW+EArRmwTwssIoZW3at
         bVm8wt6sR9Zxt4g+VfHH8LUD7FUCnWym+2lf1/dFfygAcMM+Wmsile2jHfm5mtYvaEbg
         osYw==
X-Forwarded-Encrypted: i=1; AL+hErFBeJg8QqgytzVkhjGV8R0xeC8k47uEwVNsFnhtBohEwZPOHhz0VHsix0S4mjm2qvrtu5b1/9x4X6WS4XQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnti+TmkKKwRMFpKBs27J1ko650SIuNXER8/Oex9CR4j0QcK+S
	CjAfF7hVNQWZJ1VVicdLGYYZw/JEQ6iou6+Qt/Wfz8/Wc26qkJPXqjuo
X-Gm-Gg: AZFdTZfMQommibPI0xeRuv3esIyY/buCZ/0U17mko2CV3tJQshLol5ikyVhzV9dj805
	r9cHbiRTg+OSrKnpKnqvjumeasPE0x1cRfogAA+4ML+jGyXQ4SXJ+vMJ7gLWzt4FU798zF8Nvqi
	DYMLfpisEGWaq+taS28o/RO/2BAqICHT/N9t2Z8WbaWsLNUH4SKaLbsw6Fe/Umn00xHD2a32HQ5
	wj6lUf4pv8n4sFiBIcE1jARZMgQo7/ExiE8fXDrJOdBFAY/NcnJBYoXg6z9k7NXaWZRQEPPJU51
	6jYTzoJ27rC2fi7peCSLeIkQsZALwZF7DcPWAuHCRcJpivfVBW/ZuEpsdr+vJfakImlawO8+EFZ
	EkVYyO3BnPvCjHtVm+4ccutjJTXHS+iXyHN4QIwPleecJnQFGg+isaZJ4WcMQfu1c6DQpzD/2nR
	CDMXLnu80zWRsrKPLgGYJFQASVsn2NRLRBIOhk7apS27vTfmnJP1vIS/G+Otb4KqDtsWfg1uWha
	aqR7dRMrpmojbLPWjbiGQMFEltYaUvKf6gAoGCtkpcGup0GN54WT4TMMxVcWlKqhsWE7zl7StzW
	VxLu9Jhw05i7RZIUa5V8MocHAcIkN4X/tFNAUoncfqf5Iwj/EOJptUUugpfBGR/3S6FgSu/7Oc5
	B
X-Received: by 2002:a17:906:c141:b0:c50:79a1:2a9f with SMTP id a640c23a62f3a-c59ea82c134mr1393857166b.38.1798542386141;
        Tue, 29 Dec 2026 03:06:26 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cc84csm852786366b.27.2026.12.29.03.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:06:25 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jonas Gorski <jonas.gorski@gmail.com>
Cc: netdev@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: dsa: b53: enable assisted learning on the CPU port
Date: Tue, 29 Dec 2026 12:06:23 +0100
Message-ID: <20261229110623.660447-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAOiHx=ngwdu6G9fPw_t9ihsaT2q5fvC0tBTH0MQ3NJyW8500Hg@mail.gmail.com>
References: <CAOiHx=ngwdu6G9fPw_t9ihsaT2q5fvC0tBTH0MQ3NJyW8500Hg@mail.gmail.com>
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

> Nitpick: sending frames with opcode 1 is unrelated, as they only
> ingress on the CPU port, so the CPU port wouldn't be valid forwarding
> destination anyway.

Thanks for the review. I'll drop that part in v3. I meant learning
there, not forwarding: I had cleared the bit of the CPU port in the
Disable Learning register of the BCM4908 by hand, and it still flooded
the frames for a station behind the CPU port. Florian explained the
opcode in 2020:
https://lore.kernel.org/netdev/6a86a756-51c8-51a1-b782-5dee7baf9b77@gmail.com/

> It's not that the switch can't learn, but we explicitly disable
> learning when b53_setup_port() is called for the CPU port(s) (as you
> wrote in the commit message).

You're right, I'll fix the comment.

> Neither BCM5325 nor BCM5365 support disabling learning, so their CPU
> port is learning and thus they don't need this.

I'll leave both out in v3. I don't have either of them, though. If you
do, could you test v3 there, with a station that moves from a LAN port
to a bridge port outside the switch? I'd like to wait for your Tested-by
before the patch goes in.

b53_port_set_learning() and b53_br_flags_pre() skip only the BCM5325
today. Should they skip the BCM5365, too? I can send a separate patch
for that.

Kordian
