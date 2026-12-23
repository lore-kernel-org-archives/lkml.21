Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008855;
	b=SfZpT0SK/W7tOU2Ql3BgmBw3MZCy41mU7SdYRPPfE/LGspcrFw3zynARhhZv3J64r+Z+
	 n+Yhhty08woXO/oAVVl0cyU9jXVoQOAoj8uDuyIxqRrhkbJ0PLpoThbZ6CTV43a3QIwyM
	 nFwSi0zxCRhytsSwRAuTmsi0v9VAhnx7lS7Ix/qpNL9IWp7BpDMmf1br+p8hGKI/jwCTr
	 jAc2E1vtOvuNo42KHcWefIZCg1kwMOQcvQcCUTaE/PV17DAn2iiWHvHMsQVexUbgnlt2Z
	 6E913iPYcvkjlIW7cCuoN0WqZyBC4umknKmEnYBxzqejjRqhpX3HMA+Qg/HwEi3QF9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References;
	bh=dusMRpmVZVo8kMN38ypJYoL1sMbVQFb3QwD6XwVbjPQ=;
	b=g1lkIcwr3CG7RnfO3aOlANceOW4fCjzUudTIHcZwr23wL3d1pJFbSDwDyLayx07LpZdC
	 1NWS1vbepZbS24Nfc6rnHdDkFANLv8Zo8UJHKE06BzapMUvPnDNszHwjFJwRUGzWVyca0
	 5KdaD7FQ/VzfKCva+Xd/hhD8QjhqRBAR7r7HJwjLG9OAcxcmKfosB17amFVxlkdYs3d3A
	 zGJDfAslnM1spgX3LTVi65UkFd7CBcBYnuPfIKdYw8cEk9Wq4UqWyhpQBU9t6vLghFaZU
	 jTlDYPALHtFEtlJzmAky3tP1Ai980zymLtK/KelE8qPROfKDVWLP5DVYUnrmKnB2NAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRIkFeiP;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C55606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C55606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRIkFeiP
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1904917eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008854; x=1798613654; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:cc:to:from:subject:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dusMRpmVZVo8kMN38ypJYoL1sMbVQFb3QwD6XwVbjPQ=;
        b=SRIkFeiPNd+BeVQFVRYri9LUcsq69InLH0rw1uATrq7dq9CpGJ5PpEbx+apSTfpkF1
         555AuwM2DchsXrXGG9cOPxq1MOnBeZxFslo7pbh5beoNumYWcYz+H4QZVD2c+aF4wCno
         xigmq4vXIMWWXeMrD0QGc0Zc+Lyg0eRfgfZoiF8Igz7azjKiZ01rAtNhPcaiwEM9K49a
         ENabJJbOAAXbsaq4obLJ1l6zXYUGs7D+Zwbzgb/EVGaoreC7A1ykSi9E6SYh0/mmpc56
         BRNcjfCmcGvVUvt/sGFhRY6H0QP5TRsnwZzCWmvvKGB9oCJCowq6/cm9Il1bmra/F0Wm
         gpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008854; x=1798613654;
        h=references:in-reply-to:message-id:date:cc:to:from:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dusMRpmVZVo8kMN38ypJYoL1sMbVQFb3QwD6XwVbjPQ=;
        b=SHuADKZH8bqihoxbcBeHhkVqRsFQzJOosxfQ/Re45xVR117MYaM05GayuBiFbxzcgt
         Us1vijNUKrP3tnFjdOD8aeAMnPyebaRFmIQBpps8iB1a8HKuk8R7Du3p4ipEz/9o0SXj
         hfSeKZQQ7DjZDoRDndlnezwGQvv57hh1RI2B60BHaAZegTkCdRJ7p4DxOakZV+P2zvs5
         04wC5IGxRKdhlVvxe1nVHF7UNDPML/jlcKvEhm65tH1aKoxo1vhq3gYyCypBNKtJXgcc
         hp4mzG3/e/ZSbvmEmgEbPC+JSu8PYRRVKzou+UifImQnfKCd8h8ik+u974/HjBG5Zx+9
         /WDw==
X-Forwarded-Encrypted: i=1; AL+hErGfmF1AsrPs6UEc6GP9h+erOt//AUcMcQSrNxa76sGbNMTnUlxSWPQyouo0OdhKk648KZv2vlX+ECpjs3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6I2FF3fBJQoB1dgRLCos/+VF5iPSL+jH6hf6adJnldyvW899s
	3Mh2owv9/o0DnvJDDXaD+QDOMuct4rGLRjO9Q00RmtdpqAoiSlADn3gg
X-Gm-Gg: AZFdTZdVrLD/LmfaECCMMTwYfY2402/y/01zMdKtvO7Hch5q3JLnZP3igPUGca0pG1J
	qG6Lx6CpJTo53fxwdCM4NjjOu/76UjQpEDtl6Nb4Zj9VqovkFVhqLhLqeXYuQkY3FNy2Twr6l6H
	BwklL6t7dEAcW90Ihh0b+bAUuvdc3kB0Xptk7cNltLKwHpaaRQ5s2nQmfq/ebkASQbGaqXGqaWI
	1mS9JRGzSsRIAgxwv5SVCni/i1L2I+TVvgrNvE6luFZZjvfnYgoOHbRfYvEN26/VdNlug2hCsil
	U8pGpAo9d+CDrIy4kcuz388mfaz1HkWBylcV7CsToNd5OpfDwt3ThfTfh3S/nKWkIxQA4MES91J
	FpyjugSH+iSRmS4+CkOt+Pv7ggpDw9s2iwsnoAOEeQAoHA/1WarEPnDCdK4S4+911+q5Lv9NsHi
	MdbL9qoDwLDFpQtPMYSEaoTME5zZqVDeAlM14Nlq/3DllGBNbuLourowiZ2PRqGnMzQAoFt/9IF
	+LiM1YIFjLfmdwgAb+zuLCf0KQpNSmMyLsyk2ppmt4U84zLT8+VFoevjrvYkuoJ87nJHSyQ6YmP
	u9Ovd6WfpvGOYBblkm4WMVPBaga952Am/AHwVxcHorVFgrimGv48niLtahuAzg==
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr6641154eec.1.1798008853893;
        Tue, 22 Dec 2026 22:54:13 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm43233436c88.8.2026.12.22.22.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:54:13 -0800 (PST)
Subject: [PATCH net v2 1/2] net: mscc: ocelot: set the entry type in
 ocelot_mact_read()
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:53:34 +0000
Message-ID: <179800881489.3073250.9549582078165736940@gmail.com>
In-Reply-To: <179800881488.3073250.1300029679272127517@gmail.com>
References: <179800881488.3073250.1300029679272127517@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ocelot_fdb_dump() derives the is_static argument of the dump callback
from entry.type, but ocelot_mact_read() only fills in the MAC address and
the VLAN of the entry. entry is an on-stack variable that is not
initialized, so whether "bridge fdb show" reports an entry as static
depends on leftover stack contents.

Fill in the type from the ENTRYTYPE field of ANA_TABLES_MACACCESS, which
ocelot_mact_read() has already read.

Fixes: 531ee1a6a325 ("net: mscc: ocelot: break out fdb operations into abstract implementations")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - New patch, split out of v1 (Vladimir Oltean).
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    Compile-tested only (x86_64 allmodconfig).

 drivers/net/ethernet/mscc/ocelot.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
index 9dfddad1aaea..c6d5d1883d87 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -1563,6 +1563,7 @@ static int ocelot_mact_read(struct ocelot *ocelot, int port, int row, int col,
 
 	entry->vid = (mach >> 16) & 0xfff;
 	ether_addr_copy(entry->mac, mac);
+	entry->type = ANA_TABLES_MACACCESS_ENTRYTYPE_X(val);
 
 	return 0;
 }
-- 
2.43.0

