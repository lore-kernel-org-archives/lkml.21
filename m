Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743351;
	b=xBjeITUkGuVuMAXdnUHmNLCuIZTD77hwrCC2U2zpmE4t04yL2bdFcl79L62SbbxOzSjg
	 M3wKLUT1VEaBE9XAbK1F3yemvFfBb/pGKBs5eRhMV3o9XjKOH4IK6du/eRNOON1BNjTS4
	 6SGcvfcULRUhasqU/2SMQRKgaVZRya2RSMVRpwyMJfk8SAW/J21HZL/CStgsxoI0LCy+3
	 wglrdPhW3Yk0S0OyOdtMgIDm0kdGUUeMnKx3qxN1+AuhSu14fzp5hAZWZ1nxUegY5zZEg
	 UA1evlAp+kz36JKR99K4/zD4twt9iNp/+R+WFWd8mqSoxXBXixqNX01rBjOatBEnKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
	b=JZQ6p7wRsay2HxnMWsd+uGijWV0IkHrslbvLam52QuCFFJP8mySsJiIp7ZfdT6rxrMVP
	 /EbWr/eNnd5fNucUn0EkdJ3nn8svaKG9MLidey9DyU0lw//+lZuN6es3xuulYyk9skrA+
	 rhe27+x0nRtNziYbOhecOY6bp1kJaR4HbOonlbFqHF0rQxYfd3lph5480pbkyWZWeQDsf
	 ZPJgZGivFLuBQUWqFLeocwSdQYQAX3H9Ol5Zhrp+VR2APBYyEtmRuSheWTo6ipd4UBsbh
	 14tQWxTVgPV/JSHj7MdI7y4pyEVhmPLG3AC8t6m8Pk/+yseiBi6A1zklBiamOhh6zzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw00sheE;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831DB606A6B6
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831DB606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw00sheE
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so988449a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743351; x=1797348151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=cw00sheE9jQ+szrAwZohj+9KXtKom0+/7qaPtpUeo93pYHOfUV63ECTNncKPP6BPP4
         l9kB31+wdfmb08QqqeKkPA3HWI4emo1UlqeAoET4Oemc1Ljwde8i1ROhFD/ZqwEAtpHk
         YDFK8uZhDL3qMTy8ExN3WpU23D/ZvXL0ZMQENZkiVvWGHBvXNo5o8qEF+iqGpLd6DreA
         GxIigubCIYHVAWr39iD+iyAHsNvXGDqBuALRGunOynPtrju13J1GB7/l8DUNlCsUkrZY
         dVW/fSag/9iOWrnUll7rgFGnjaHBmotwSxg2RoR5ThwGe/THFYCAS+saTKmmY3pxpA3x
         cPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743351; x=1797348151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJrnOIseVpJmMUJvs4erCZLDL6uPmkfrdEv3OpAGMpw=;
        b=QGguhqrl8sK4PUtwEeb4hS6gF1iMwLRr1OjX8gzd6IwcjQYGHRx1NS4lCio04wql9Z
         HLp3+avLIlHRRDlMR6QLlYez9x+PBi8MeNXNmxQ33ADgYDWcxuNad2d/AAjWI80vHz89
         qnajZtd6U+00iMOmbay/NNMKO73vYxk4CklUG+995WUHtHSb8tu2wILrqTNtNiXlAb8r
         CK9FQJRZtR2ILcgVeZM6F/fE5tJS7/X9xQsIcDu8+6F+xgkQqBJBJ0hHax3H7bZwQpj1
         N9dI9LZOZHDNJ01NaWGPvIUCffzpnUvB4z5IXjqEsLngiwcnFcujUq6dqvy1dSYYdnWM
         s2Aw==
X-Forwarded-Encrypted: i=1; AL+hErHZpgTh4I3ZEjJe7cULgw0RS3VhR2xGqKYoswXG4l/f1esUWLIOemP3wRLS1btrMCZ8P3LV29ECyZoMHRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEesJPEcnDf/pvS77N4PMKGvPbXW4myWt1s24cAwCppHB4IQIrl
	OTFRZMvLcYNA/nfbiZcm+vY19SKgk3RINHm/SRjQeSDf1GKW7aiF7dzA
X-Gm-Gg: AZFdTZdfN2tZGjIGAxYAC+tYVWBmNLF0uu92ZoPFvYm8DUUxCy9zBl7iEp0LvdeOKfl
	kUH9EucJzsrQ2q3HQ2bxfHvPwWbT5G6QI5O+3D7O5E2/xPMFkaVQl4LLsMc9Ork0LBA824iqJ3f
	rTl7DaySlA5dCqRaq4sRO6FbFNP80PHhXZO8E7PcKgxWrjXetL8Z9QBMHF+ZJzHTHCo8MO79LOE
	K+aUC13vl71pU8chmv0aO/Y1rt2L1YdxqPGfRbW00sUDf3JG8TQujzXXOYHu13Mj/1uPUswhmyU
	C4cbIqEVhW6TeNBI8otk7AxxDlrv9Hy1Mcv1zi9k0u9XJ+DfG5TKFcrzuMUDrZiLBGKfFVdTaaJ
	2T+1T75peVizcf3PN93i256ILcCf39siMCuq4kmHriwrGvQ4GQMLanWNcWV1kcm+enBcMedi050
	3T+4w4nMrP1P0hiFcHsUfJy3Jm0dCtBzHnikGqHjUVzt5KMQDbbsnXFv8Hw6LaCq3grpwVfpPCF
	WEQRjgDLE5SjAJwcb/awLBzwwzekggV1La8xzYjzd8opPqBm2P69nMqF64N9evDRfm4OaHLegse
	5/CcVMrF4Mhb9g9FXbpJEDEm3OSd9+E=
X-Received: by 2002:a17:90b:4990:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b84bd0d7a9mr1723941a91.6.1796743350823;
        Tue, 08 Dec 2026 07:22:30 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:30 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 21/30] dmaengine: xilinx-dpdma: kill vchan BH on remove
Date: Tue,  8 Dec 2026 07:19:38 -0800
Message-ID: <47cb023253f47117ed6846fa793590c30671a18f.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

virt-dma now dispatches completion callbacks through per-channel BH
work. Cancel that work when removing a channel, while retaining the
driver's separate error-handling tasklet.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/xilinx/xilinx_dpdma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/xilinx/xilinx_dpdma.c b/drivers/dma/xilinx/xilinx_dpdma.c
index d9a3542c4531c..7e147ea11368d 100644
--- a/drivers/dma/xilinx/xilinx_dpdma.c
+++ b/drivers/dma/xilinx/xilinx_dpdma.c
@@ -1685,6 +1685,7 @@ static void xilinx_dpdma_chan_remove(struct xilinx_dpdma_chan *chan)
 		return;
 
 	tasklet_kill(&chan->err_task);
+	dmaengine_kill_bh(&chan->vchan.chan);
 	list_del(&chan->vchan.chan.device_node);
 }
 
-- 
2.43.0

