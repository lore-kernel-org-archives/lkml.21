Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851680;
	b=nc56v6zaPnQdsxtPhelsFA3rkovyx5iUYAUmgTD7OT66VzBbdzutC+5hiKzKeiHtlKek
	 CxZziUWzxvMmSonNGUCArY4QqIsBgbbgg9uaN5nZmvV6PCKgyPELrGQ23I3/SSBufL8N8
	 DQ3KnY1RXYuv0jisljwqn6lc1nVFm8Hqcgtdt+EB8wG1ypPBiO6MwDNf+VVGmzoM9RR0U
	 cR9LypVykreVar4ZnwrrmKOTp4g5wYgf1fPSKyQ4tD87ayPQYngUt6uCWn05un86nCJsD
	 /cZy99UCJEGU3mLQulcNH5/wnlDC34AdCwHEb2ha42NaympyHryXNCIlS+VrxEgRr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=We6tiE3MdU3v46TTKlIyRLOmBqNHeL3+u8uy+QaUp34=;
	b=Jta9K4Dt0bjQOReEIrde2SL3tyQIH1sm8xQ6MryDxhx+Aniar3UVMZz0jMIHe01zz7Hn
	 nXDv6M+6BC1nwdrFKvmn6tjt57t9LVuAvy/54hwjymetrSFd9p7sVbD6eNyAcsH/ScEL8
	 Ic4h3zXlyLtH1oaudArcFUu78QGuzWRV97jJc+jXLzew3TA4Z8UJmo74qF9jSwouXFOzw
	 rzcc/sua7Iwamoozs7YL+eTQDK9tVXPNGRQyUavUPiSiEJYOoQSvw/yrJPucP7lFRPC4D
	 dv88cW0WaQKwp8sqsR+X2bINUxQ+POYG5lF1rUDf47zqvzKS6sj1WaIJBQtdhakN54A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wz/zij6p";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE76606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE76606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wz/zij6p
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1751618a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851678; x=1797456478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=We6tiE3MdU3v46TTKlIyRLOmBqNHeL3+u8uy+QaUp34=;
        b=wz/zij6pDgmlIyuqobL+6hkTj3qJGnT6ionWFHvXM+ISGuOI4le7chs1nHl1Lvgn8G
         PbA6UC+qsI1oTzD4gtfYQzEbmvd24w7mMJcn/flKRcXnn+31TSxwaWZYDWwnqgzxNacl
         2Xk+sanvSI/PJzTBL3BBILnc09P6tkEiBR2IG3fWr6XpxaQ+jJN3NQ6vsRXgYX3Ep+v1
         /9Y0zBXOIgqVFUjEH8OBnWQknojK0urxQajdK9Jd9C7NmJ8fI6L9q9y+4//kAjL9smqV
         LHA8qEenEdikZ0PP6qRIe+3TXJCSoU8oJTYbxGV37Zq5ymNSbIPeKNXlSTbNhJrero95
         pwlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851678; x=1797456478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=We6tiE3MdU3v46TTKlIyRLOmBqNHeL3+u8uy+QaUp34=;
        b=OrzFWYaYkkL+9sLq8CX0o8rGgm1m+Uovfg9vW0IDpLxEJhqsnLIF2fRV6FkQqidgDG
         AN0b/1qI/TFilCdGByjmLojNFyYyCG7OIoDyRTXEgr5fK4rfbvXsPhNUHxs6rPVasRdx
         tN77eIOgIOhp/vpjHGFDm2p+hkSv6YCtOTtkNYeHTpVaDs9eSVuPgTGyM2v38bg4x2ed
         ZAw9kk5Ditstw1J/817RvVPayUmxS3+3QyL4NUMSUlFtMzgHxmQdMIL4QQ78pD3c+F9s
         7NlhxE+A/tiVSbioDaq4ccaauIh5nFdel/m9N5U36KC7DTjSP+Mp4frT6RXrdR1f00N1
         Df6w==
X-Forwarded-Encrypted: i=1; AL+hErEpIXuCNFEYDX+h0XYyBgZhftw976T+yZB4yqUnM22/tauzF16K52vmw0ZvQAkgpntspCMSKKmmuoCRxsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6aBv5NF0lR2smTVwZbMFGyoT27uXaxuhvDRJaOFjHY4rJt7Ec
	+cU8lwi1ohZTkB/HZW6JCZlCGFBcg9fF8Sna2irvzrpcarxgzoKQJUfcpCvP/abe
X-Gm-Gg: AZFdTZfzRIfv0VqFlpWq8Wo7t7VVojonE2S8PSUexoS+9zq7g7OS417vZcumQyee1Kh
	xMsU9wW0ayuaEaUlyBVzH1f4HOQBBIa4TYQHrThIQm5Qtf+ePdKzHvxrFduW+gq4MsgAe5Cugzs
	QZLmN3NMGwP7rXg+k9NV/BZr5e5P8BAAFQ27jyI7JPyGaqRMDKvQP4OsyKEpK0hrLx5XvQcncvM
	hqxQ8n3dSBtUXr0FWTpDt+A0mvp72zJjs7r1FBhaMi+7kb/ET2uc3S8Cz2qXKCTSjUcffJb5wR0
	+1wV081fTfc9Yx352jiV83EIcHibtS6DL5irwI5e93DSoGTIT5vIUAYV1afgfQqtv2naWsoaAOs
	EUu3CoA6It9TqNYTuxVUz/ps8SzCg4RJQo+LPkiIRrRy3SX/ElgkOWDHIkGCPLjIrmtoFpsYoAH
	M+mBjah/qivvsRKlpUp8AX1g3XjoWhgiRCFxE0xdEEb6GFLXuqR0L8RH1OT0djHjdbqk2o0elOc
	lPAQTgqlBQ1O423S9U4dfUdNoHGZaJJuY2v06p+bVaWGVLUkkoTVrxNbU+NTevC53UqH8j+1k3V
	M/MZEC4Q0/WKIgsmg8db5iIRmA==
X-Received: by 2002:a05:6402:c751:b0:6bc:786e:7cfb with SMTP id 4fb4d7f45d1cf-6be65f9e838mr2633569a12.33.1796851677203;
        Wed, 09 Dec 2026 13:27:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm1019986a12.16.2026.12.09.13.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:27:56 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed,  9 Dec 2026 22:27:48 +0100
Message-ID: <20261209212749.407130-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <816aa34c-68f3-4263-89f6-abc97cdef6cf@broadcom.com>
References: <20261207221352.64396-1-wafgo01@gmail.com> <20261207221352.64396-5-wafgo01@gmail.com> <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com> <20261209081420.26328-1-wafgo01@gmail.com> <816aa34c-68f3-4263-89f6-abc97cdef6cf@broadcom.com>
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

On 12/9/26 10:46, Florian Fainelli wrote:
> Yes certainly:
>
> PLL_LOCK is bit 11
[...]
> LNK_STAT is bit 0

Thanks a lot.

> Do you think you could do something like this:
>
> 1. Add a serdes_map_lane for BCM53134, mapping to port 4
> 2. Reuse b53_serdes_init(), the PCS ops and link_set.
> 3. Add only the chip-specific PLL and 2.5G init as a helper in
> b53_serdes.c, with a PLL_LOCK check.

Yes, I did it like this for v2:

- b53_mdio gets serdes_map_lane: the IMP port (port 8) maps to lane 0.
  The b53_serdes read/write helpers use B53_PORT_MII_PAGE(4) instead of
  B53_SERDES_PAGE on BCM53134, and skip the lane select because there
  is only one lane.
- b53_mdio_probe() calls b53_serdes_init() for BCM53134, and the ops
  get phylink_mac_select_pcs and serdes_link_set from b53_serdes.
- b53_serdes_config() calls a small BCM53134 helper. It writes
  DETECT2P5_CTRL, stops the PLL sequencer, sets fiber mode, forces
  2.5G, starts the sequencer and polls PLL_LOCK. On timeout it returns
  -ETIMEDOUT.

Two notes:

- With fixed-link, b53_phylink_mac_link_up/down() return early, so
  serdes_link_set is not used on my board. It is still wired for
  in-band modes.
- I only fail on PLL_LOCK. LNK_STAT and SPD_2P5G also depend on the SoC
  side of the link, which can come up later than the switch, so I only
  print the status with dev_dbg().

> DETECT2P5_CTRL_VALUE are bits 0:7
> DETECT2P5_PD (power down) is bit 8

OK. v2 does a 32-bit read-modify-write of bits 7:0 and does not touch
DETECT2P5_PD.

I tested it on RT-AX56U: after the switch reset SGMII_STATUS reads
0x0e18 (PLL_LOCK, SYM_ALGN, SPD_2P5G, RX_ALGN, RX_SIG_DET), and the
IMP link runs at 2.5G with iperf3 ~930 Mbit/s on lan1. I will send v2
soon.

Thanks,
Wadim
