Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776757;
	b=lYvDf7MCiNbPbZSjQZ1GfP420rB7WdAtjls2U2dzusnoCJ75MwFOkaIpiH1iSVsyauKm
	 1c2W4YKnyuMlrEEo2zc4VJfc5uBZU85K5ultOUGOiZ6by4KBLNQ9uLLEXZ782FDMk1ADK
	 2bWEA/tKjZB6Ig7CQ4y9ICWuCSPVnI0Qov+p09XoS67Nxdmos/dWeBWPWT5o9gfGHqk8n
	 34yK93MATFsXWgThm2Am8Go5Hpwj16Gxt17y+S5pbTysug2GjZHJlDewDjZh7jgpSEfum
	 8J/e7lptriLf364Zj+DlwEndphvbfAMcTkK0Hzm9V+Toe04QAyLuU62CSrAJY3n5R/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5FJqaBYcChUFIO9VCljJQAmnDeNoUSWcCeFqTrggAJY=;
	b=RK/4j6V9FqR12sCNxjHafLAstgbvB74DrFUoxBAar5m+JaQPwdLvO0bb3T6l8qrDgxgv
	 uQ2IEO3pEyKkQ8GoeRegPRbPOY3VUzQ6aqcSqp9fVBiEbmiN3dwUusbRZ71PtTLm3oxG3
	 MUSwDuJ8slxgf+eBPvdU7eD9CWgIn0zK94z1lGILKGKXo7EojKie/pI7H9fohFFGmB3y1
	 +0qWGbgMDKbCwqbyFLXQVKdWRPsdcmBxI77PveVn6T7UD2WYXvZ+W6+M9TVxqsI4LZxJR
	 XHWL7YgB9IcsPpHcoVboSr9CTzD0Hfpu8NM+kZK2aW+en8YM6LM3H89Nvinwf+uRfvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unhiQd9T;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43A2606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unhiQd9T
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso854207b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796776756; x=1797381556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5FJqaBYcChUFIO9VCljJQAmnDeNoUSWcCeFqTrggAJY=;
        b=unhiQd9TapeApjyp9NC2X9UPi1/KTwPTyRumMT29HD3/iZgkFSzyox4LE6o776JaVZ
         k+RSt6ulW1IYnvvc/NeEFjJwxpL0TJkoZmInHbyMv5CTK+85QYZdE6ZUOUwHwae5kAdV
         JVACYBLYQkehF/w27LP6SrhTKLaznJyoHe5a06eFPeC4N7IZCddRK83+u6nJZeJmFTaZ
         brFfzUExrMoN8ZXp9L+ChJ4LJkN+1sXApjlzpVSShRIQfIaPFlmU7OC1r3gVChqr11/N
         D2bl/Dv1xbbqFeSU8eCgARppInam5IEmSf51CzQC/ww4DvZwEauoVOoGwomMARtRQMFw
         LvVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776756; x=1797381556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5FJqaBYcChUFIO9VCljJQAmnDeNoUSWcCeFqTrggAJY=;
        b=MA7SN2tbTdcmMMJVKqgHrj4PZY6tHake5JcT/IRblzTOQWStNzr4pqBe0pBvuXNLa8
         Fx4OLm5mr+Vnr4mP9xzJ1ZXceU+uFQNyphSbtA3Axw3o4aHXbrycfLyPwMXaOM262l0Z
         A/seM6DtGfo7Td0nHo8rWcg+dixS50vNb16pxo/FmRjAzT2no26GDW3Xh097iTjAO8IW
         Vg4IiueJ4Asc+CfOgvd7X8MzKu0ET6S9Tm8L6TI4ep1xR2HIciz+rP7UrO4WlxggMXJG
         cIzdwBgyI+z2oHGC0migDTMCXAAb5e8LW6zwswjRjsEWsH774ptQ6OWMR3bX2G4VQR3x
         wZvw==
X-Forwarded-Encrypted: i=1; AL+hErEDMK8Ab2ulY8mlJ+dHMfWgfCRxhTOPdgyDx0iE+dnW1jAWJ4hHTHyNjeTaL814/WsGJnyDqae9GnClfvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeLWesmAGMK5m1wB7KGRjtpZjEHTrBnkv8veJsmRK7je+zTPkn
	GXcQIARoN7VEdV5Sn7c8EKnro99Kmi79zm8hJeigNT3Sn4JAYLbkj2P6
X-Gm-Gg: AZFdTZfBG1FZOTePVwknUpjaNQMDOBlOxY99tY1eALCfh7+uihTzS3/z7uawbFyBM5b
	pNsf+W0ZrBGdF2m0ENuXY+RUrZaee6zLPR4mS6ykXXxOTyP5/ZX9dIvY8Ua4ugqKkhpFc6Kvf82
	C1u4d6Br+OzjDilnPT9N8zx5GTZPyTBlmo/ZFP/i9MhDH1r5JjzaV5VNJJutY41YYzQoPEythQr
	5JqXs+rSkyYk7VE8q5pHv94TLQTxv9ReXHy0bxyfkLfhSe3YqYKan/KpSRCo6I9hMmGlZBC34GA
	0s7H1z6YijPQQkdQw9nXuQCsOb9VEpZTru02fnHNX5qBmx99ZxRu3rEsY6glfh3XEA0EJxVdBeu
	9TLDiHmxqawhyZArFPU/qrhF0vL4zfyD/zzfUTJQFkHJ4QEmnfyfJ1Blze/MftRu01kxIdikgo5
	bSXbNtWJywhPtrKLfW6tb+X2qQOcbtqHFXFs9vi/lV1gJZv94ItcjK2x3BXFOAZYwv3qU1BXUqK
	YBg1hGb4bbaJinRMyli8ECe5x4XIG84c660ZRssvWEWTDNgKCfloclSbr1bk+yRjakDZ2CqL110
	JXCdl+0oPHlIlD09icPNUslwSFFAFgETIU/w3UKc6MFjs043qEBfHjw0ENMlncuBxxVay04=
X-Received: by 2002:a17:90b:39a3:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b86f1173fdmr1024579a91.2.1796776755918;
        Tue, 08 Dec 2026 16:39:15 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870add77asm1173448a91.11.2026.12.08.16.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:39:15 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: Wolfram Sang <wsa@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mctp i2c: initialise read bytes when no netdev is selected
Date: Wed,  9 Dec 2026 08:38:36 +0800
Message-ID: <20261209003836.1284176-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
References: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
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

Adding Wolfram, whom I missed on Cc for the commit in Fixes: (the
netdev cc_maintainers check flagged it).

Wolfram, this is a backend fix of the kind you asked for in [1]:
mctp_i2c_slave_cb() returns before its switch when no netdev is
selected, so I2C_SLAVE_READ_REQUESTED and I2C_SLAVE_READ_PROCESSED
leave *val unset on that path. The patch sets 0xff there, as the
callback already does when a netdev is selected.

[1] https://lore.kernel.org/r/axhZiQKpYJ-tlo3q@shikoro

Eric Yun Lin Chiang
