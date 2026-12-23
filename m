Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031748;
	b=NNlzT3BAGUG5hjjUO6wAKoSrqbF7yOYEfl8avaJtbwazlMhxVG9B22Uv2fwbRdiS3hA9
	 BzzVCLih1BIAOYgjBcACcu9BAGoO82H/h/z+CmY8+yqcOteEvFnhLL9Zah3qHrnhTNOLm
	 1/vsqPAXmXJLHnZC4vmEOaCCmSf7ItUi11gcC55fCt+jvZ+h7vwwLc6aTnWPGFkSVg2F4
	 vT0bIQNGXS4oM5TCNF/QJUtqk5L5p07pGxtDk16FCerBKtmVWCiye82AgpZrXo60/i/Ro
	 IK1Kz8Lm9ra3xsDl38tDTpn202fc50FcqZPOD/1FdHYRRiJQQVrbFKrJHZ9Mx6OHRuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031748;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ZnoItC7gTD8BRcFEa+O0hG5y8ZYWefHwe61L7Q9Is4U=;
	b=KNJI92oBxucgIcO7ayo2+S48cvx+WX/7IyiHFWB93qRSGJi27nxiLWSfj5X06/whEXwL
	 qnww/8C8QyInFCrN9iB4j7DR9FY5pj8s660y2mRsMnpiiPdkYNg+FLksmq9iOCQotJ8w0
	 SEfT4MCt5SVzFFXF9zSJceBNR+jlPaZz6EYAT8upTkpDtNpgM4xyk4puTI91CFO5MS78O
	 ueeqF2P4Yki/+b2olco1vMzVR8vDPE1zFPcbozOLyqZNsy7Q0liALPF5U/FhdeRqcQhtA
	 SR5GA+ap+m7XAv60exAyr4g91L9wKyLrqqBmPUzmN2CGhkECHPsiK/m7FrE9YastdrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC22606A31A;
	Wed, 23 Dec 2026 13:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpgz9t1798031707td7ab68b8
X-QQ-Originating-IP: k+M38Gb1a4TeS94rV9CpSrw3BTaV8soV+3IgHmHc06U=
Received: from [IPV6:fdfe:dcba:9876::1] ( [116.25.93.32])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 23 Dec 2026 21:14:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5033115870118929444
EX-QQ-RecipientCnt: 14
Message-ID: <61BE3900F6772500+4d3508fe-cf7f-44e8-a801-93cccf3a8bc1@radxa.com>
Date: Wed, 23 Dec 2026 21:14:57 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jiali Chen <chenjiali@radxa.com>
Subject: Re: [PATCH wireless-next v6 2/3] wifi: aic: Add firmware protocol and
 SDIO chip support
To: Yanli Yang <yanli.yang@bedmex.com>, Zhirun Liu <zhirunliu@aicsemi.com>
Cc: linux-wireless@vger.kernel.org, johannes@sipsolutions.net,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dijiaxu@aicsemi.com, chunqiuliu@aicsemi.com, zilinwang@aicsemi.com,
 cindywang@aicsemi.com, liheng.wei@bedmex.com
References: <cover.1797474519.git.yanli.yang@bedmex.com>
 <1f7079bc168b52b7d1d8a41c843a1e0e374d1379.1797474519.git.yanli.yang@bedmex.com>
Content-Language: en-US
In-Reply-To: <1f7079bc168b52b7d1d8a41c843a1e0e374d1379.1797474519.git.yanli.yang@bedmex.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:radxa.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N508qgQ+dYxYBLKLRIatYtHL0zelEgp485m6v7asHaYewEChzLQ6RYHh
	1ehqCcCc+11LUThRZ+vssZQt8LEGY0Gg1nFY+cQV6YbDstRHvtAKT9C+LZXQAJEu5jqAchJ
	A64CEEuF9ecyxtk2oNxChj+Y3MF/bu1pe0ZcDyqCC/SuXOWc4wIWoffKH/q6ij1nHLRGeEG
	DC/AUXbWrk6KnN1B2pL21kyFf8qe0msocEk0SeA08JATKRFTqF5w6kDJSFi1tHlTt1Z6xOp
	Y3ssLjSSVy2ihdYjGu3RzU8UNekKrXDfzf8XfjiMMgO5tvTGnEF853iqzllatbc305aq9eq
	ibkjiENpKQzZ+/gYrXI2po96Bj+PXvatxSk/NJUm2hXkrMDb3BC+QLVwXsnKYCeEHjxf9Lz
	cHpTLLMLAb2LxpCz4SQaBgihuV5mcr2U4/7lxkoCVDtq8HNF6lGaaZZWpmFSAPR1zSq5VVb
	ewx+yu3t14d5FHFq4aq4RyrRkd5W+SKBYIQIdoS+TWT6KGtlzOj7VW+F7fpDnFZPTjhSdwq
	QKCTKimMvYphYXng/U/F7H6zgVMU1UwrgsRXFrKXmwNnKjlnIEU8ruSQOmXIboNDxAx5fjp
	IGgG7eb9K9x2rJLNc8isWCtKkqYIfq33PqXiO1XkzvzTGGCISb+qnHYjwBu4W6tVFt5AW1u
	ieKY4MIkolYlErKowOIw9Q3r2v71AAgaKH8zU2j+jV/zbitGGuc/DKmP3PBEobJB3qH5oyz
	4Q+Z+h10fhfV26Qo3VT3fl37/g2aWXgIOUIrhGVNomZX6unKXCWj80xNIl9bh3yC2Jcxctv
	jvkjNd1ngqVG3G1umR6JTmX1ouYC06PgNYJq4+xCkPT73/H45YGZaHCytESqPxnY5Je6nJ6
	nxmrWOK2ajX/4N2/qoj8vF1AF5CkmnNVeWdjMk2P0vlx3dSIYs40qCa45cVIkyPfg2xDSv0
	uBCC5m8z0jNjl/Zo6m0VSt57e9gk7wmRkZ1LDxzVAfc7dLyPm1PSyLvtb+Fm6padFt9HjPu
	27dm6HU5QgBOSH9VaYzSu4lp7VvbyS1EYmF4ZuhwlPBQiZ8QybFt9jO9GQv8okCnKHjcHEy
	KsudZRuuyZ6
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Hi Yanli and Zhirun,

> +	sdio_f0_writeb(sdiodev->func, 0x00, 0xF1, &ret);

On a Radxa ROCK 3C V1.4 (RK3566, AIC8800D80 rev 7, c8a1:0082),
the unmodified v6 driver failed to probe twice at 150 MHz SDR104
(4-bit, 1.8 V). I used all three patches on cf8d283d5db6 plus four
local board support patches.

   aicwf_sdio mmc2:390b:1: cmd timed-out
   aicwf_sdio mmc2:390b:1: error -ETIMEDOUT: platform init fail

The host had already tuned the bus before probe. In a separate
instrumented build I checked the CMD19 tuning block at the same
152-degree sample phase after each write in aicwf_sdiov3_func_init().
All three reads passed after writing 0x40 to 0xf0 and again after
writing zero to 0xf8. After the 0xf1 write above, all three failed
with -EILSEQ in the data phase. Skipping just that write while keeping
the same delay made all three pass. So did writing 0x41 instead of
0x40 to 0xf0 and keeping the 0xf1 write.

The vendor SDK V5.0 skips the 0xf0, 0xf8 and 0xf1 writes in its normal
SDIO path. With just the diff below, probe succeeded 3/3 times after
card resets at 150 MHz without changing the host driver or DT. With
firmware g586bc1e8, WPA3-SAE with PMF, DHCP, reconnect and bidirectional
traffic passed on both 2.4 and 5 GHz.

Do any of the supported parts require these writes, for example for
DDR50 or the free-running clock? If not, would you consider folding
the change below into 2/3 for the next revision? The diff affects all
V3 devices. I only tested D80 in SDR104, not D80N, DDR50 or cold boot.

An OpenAI assistant helped with diagnosis, the test changes, on-board
testing and drafting this reply. This is the diff tested against v6
for discussion, not a separate submission.

---
diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.c 
b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.c
index 
226170e28b9ca2df44933272af8cc13e9fd1eeec..3cd870f386b759f749d602b9397296a0d2129d01 
100644
--- a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.c
+++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.c
@@ -1647,11 +1647,9 @@ int aicwf_sdio_func_init(struct aic_sdio_dev 
*sdiodev)
   int aicwf_sdiov3_func_init(struct aic_sdio_dev *sdiodev)
  {
-	struct mmc_host *host;
  	u8 byte_mode_disable = 0x1; /* 1: no byte mode */
  	int ret = 0;
  	u8 val1 = 0;
-	int val;
   	aicwf_sdio_reg_init(sdiodev);
  @@ -1660,8 +1658,6 @@ int aicwf_sdiov3_func_init(struct aic_sdio_dev 
*sdiodev)
  		return 0;
  	}
  -	host = sdiodev->func->card->host;
-
  	sdio_claim_host(sdiodev->func);
  	sdiodev->func->card->quirks |= MMC_QUIRK_LENIENT_FN0;
  @@ -1684,29 +1680,6 @@ int aicwf_sdiov3_func_init(struct aic_sdio_dev 
*sdiodev)
  		sdio_release_host(sdiodev->func);
  		return ret;
  	}
-	if (host->ios.timing == MMC_TIMING_UHS_DDR50)
-		val = 0x20;
-	else
-		val = 0x00;
-	val |= SDIOCLK_FREE_RUNNING_BIT;
-	sdio_f0_writeb(sdiodev->func, val, 0xF0, &ret);
-	if (ret) {
-		dev_err(sdiodev->dev, "set iopad ctrl fail %d\n", ret);
-		sdio_release_host(sdiodev->func);
-		return ret;
-	}
-	sdio_f0_writeb(sdiodev->func, 0x0, 0xF8, &ret);
-	if (ret) {
-		dev_err(sdiodev->dev, "set iopad delay2 fail %d\n", ret);
-		sdio_release_host(sdiodev->func);
-		return ret;
-	}
-	sdio_f0_writeb(sdiodev->func, 0x00, 0xF1, &ret);
-	if (ret) {
-		dev_err(sdiodev->dev, "set iopad delay1 fail %d\n", ret);
-		sdio_release_host(sdiodev->func);
-		return ret;
-	}
  	usleep_range(1000, 1500);
  	sdio_release_host(sdiodev->func);
  diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.h 
b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.h
index 
0387989fac5c2a2e1cf826186b784c95f69ea971..f4a6fa09c3a8e2ad648c0853d3acd61255fd0f85 
100644
--- a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.h
+++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.h
@@ -47,8 +47,6 @@
  #define SDIOWIFI_RD_FIFO_ADDR_V3         0x0F
  #define SDIOWIFI_WR_FIFO_ADDR_V3         0x10
  -#define SDIOCLK_FREE_RUNNING_BIT BIT(6)
-
  #define SDIOWIFI_CLOCK_V3 150000000 /* target SDIO clock rate, SDIO v3 
chips */
   #define SDIOWIFI_PWR_CTRL_INTERVAL 30
