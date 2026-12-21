Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835593;
	b=5sGO6TNEEQqLaBTwNsEFRKH3/+Ce49G1wmxRyQtdmH7bo/1pdqJMJROhEfhc3RKWfzIA
	 dd+gWRkQ3j1s0vrCeYZwT7wyXmbJS16Ykqql9nSzXv+y8SEUuX4GeApcntdal8mHKYvl5
	 pEfqa5NMW6lktNWK6kDGuham54LBCmCLTuzTmUHF9i3oIJr0pmHAlqruAXHfxXmgyb7DS
	 Rzx2lF40qTaUUJlP/tF938EI/S4WdqT4XVdgL73Hucjoll8lInwg/M2Kkxzad4hfSMt/C
	 7OFzIP3Fj4333OMBV9Qtx5ZBFH1Jxn69ES++4v4hu1tevHFD9WVzgNG7th3jE0XH8ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OJ746mEOfbXupqU3BhkCa0iPkCxKFQyPpHu/fxKa6ig=;
	b=zyZxU4r1Yap8/k5BzKppZNFn2/84mkydFycV4HZAhHw2lkeLihwXIZbpFNsKsE8tzWIi
	 fhzrAS5vWtV2juQ5xcC2ryIaU2fvStIpDr7flBhKpLAhZ44wkn/L2Yc6b/P4TOizan5lQ
	 Uwyj3Sl9xFXtZxkqz/LhMcJ7JrUCfb7alIdG7EYpjQlB+oJKB06rZRaawzijahGD0UR7M
	 EOfEKBDr7a2ZsCY8wAWP2X3WcVVSvv9duCSucAuLrorJcZXsW1Ojh4vgQ9O/YzzIyglV8
	 Tm7TXrNgekAWt6p7vGLwBr1wI6NnbIemeXGYZofGxt7FWpoYrwi6gAHCBLw1GaZFrPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0F9cvStH;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F26606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F26606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0F9cvStH
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38aa598ee65so1119406eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835593; x=1798440393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJ746mEOfbXupqU3BhkCa0iPkCxKFQyPpHu/fxKa6ig=;
        b=0F9cvStHWmSw1Vmc/iZlTKOLRFbNlPwRWOSJ7+aZg3DuT3l85YOmHdES/DHyV04aLt
         mN2LZHUi/eKdvD1tmFx1+yT9GdsTbi9Myayz8mLA+SZiFuSt9GFCTiAPwNMs/MZTptNu
         4++1jBJ6jaCffXNjhXaHAfF17PEdG8ORew2TfgPBXpUtXWO+psHrpk0TZbBm8QOx5ZtN
         x5h1I2/ojy8RPpdWgePpLPUsuW39uI+f5hq9gdo5Z1Be62ECaoqAc2fnXCfXLIvRct5T
         +gQUyjPYvGHPETS+p+hpKsEg2WFMYQSMy+wnQTm3Oly3SDtUi5M0Th0Tq5rrt0pPcHID
         ccJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835593; x=1798440393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJ746mEOfbXupqU3BhkCa0iPkCxKFQyPpHu/fxKa6ig=;
        b=MCuTgm9AeLmdjcBVwGVbr4N02v0z8QRLKXvTGdJ0QRApsB6W7EH0OMxP5fPgJBPR3n
         Lj8+Jz+7M0HS4fEs7m5a3ktkDvKWz41bxVGrcK3ZqdEUWC32wOtc1Uw728T9q+pAR5me
         OKyRxsCL65CMjBuuWZ1qtgRkCPl6e2IwRTFazy8jT3KgMlChdgt785hJPiNAm3lSs5oB
         qsf9rZFSlxYhS8kopisXcyl4/TzXY0k2l2JZ48chP9GB0lbMlkfUjT8P7lyY66l/TOpB
         +LAjEYEFMzypt++YPBe+TcbgWcX0bOwpKhVpMoAVdB7fjhTZFxusGYU8MP/1gZqZCWig
         4ghg==
X-Forwarded-Encrypted: i=1; AL+hErHyKgVg2weQa9lMIoWpl9mNFedLGZSMSETw7xwBr2icCTBi12rK0YUttvWPoiaBfaRO6ywlMivsEWBcwW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR0PVGwqQaoUE8aKO5m7B2HiiSOv4PN6DmMKb+O5faX5gkRYrf
	3c7WKsmIIPdt9/KZxaRTKxqYn7GQQ2lg4b1O9uScSoQaEdygnJ+UdYNR
X-Gm-Gg: AZFdTZceBsvuuz+0fs4XLv5pMm/3/26unW5kHbRghd1fnNZrzkZMq1yY2kSmDPZmUQV
	LxSiqRzxc6mmmOPLbFcim37HVw9o4ZsTvWghplGyeCaXkia6o/URE6aYeun2A8h9/1T1dVtTS42
	J8IAWzg05OilYxqwqBizKHwF59WCYsiled3mwSQakDAYsbw35yV4aFquQpNFkn3xXgghvpRSpcx
	Fd3/70ZrQ0rp1oQ/bQ2Yz0AVYywNwh/kPp1+/sDrzlkoLrzZKgbbKeejAq4AQGf69QJKFIhj6L4
	aHLvRnxKgx7JXTmaJZQ0QWzf4GGRXmxCHj+V6Bk7TADd8hU3Tf3H0pB+1fbdJ3e5Ye/Kh9BUJJd
	Haar16nfxjl/pU1QaWbmxcbZYBEAtwJGcjVuXQdXxJG7PM4JNkBJXwIV7LEPIVWeh4Ecd0hZKkv
	2AxRyoUWEvkh2RuaHawOCwiBGUyWXlycypohytwLTlLre3rixl3LKn//TCk2WiUx9vZFg1IBz51
	6ydeHVJETz1F7Tuwp8trk14I7Wz3Dl1KLnNk6qtlO+yAfvxaMwQJ754ZkULe8Bw8uWdIGb5vcpJ
	ACVzqdUur5AsYfwHNV2F38fZ67KNqlo4N5E7hW0gIp8x01FxirZd50t1uZNFGIXkS3M=
X-Received: by 2002:a05:7301:9c83:b0:387:464a:9778 with SMTP id 5a478bee46e88-38a9a371244mr9732113eec.13.1797835592608;
        Sun, 20 Dec 2026 22:46:32 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:32 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vasily Khoruzhick <anarsoul@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] mmc: sdhci-of-dwcmshc: Fix Rockchip minimum and reported clock rates
Date: Mon, 21 Dec 2026 14:46:15 +0800
Message-ID: <20261221064624.129757-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Rockchip DWCMSHC bypasses the SDHCI internal clock divider and drives
the card clock from an external clock provider:

1. rk35xx_get_max_clock() reports up to 1.5 GHz on RK3588 without a
   matching .get_min_clock callback, so SDHCI derives f_min = 733137 Hz
   (1.5 GHz / 2046) and skips the 375 kHz identification path during
   CMD0..CMD3. Report 375 kHz via .get_min_clock so identification stays
   within the 400 kHz limit.
2. sdhci_set_clock() populates mmc->actual_clock from the unused SDHCI
   divider (reporting 187.5 MHz instead of 198 MHz in HS400ES mode on
   RK3588). Read back clk_get_rate() after enabling the clock.

Both patches were tested on a Rockchip RK3588 TL3588-EVM booting from
on-board HS400ES eMMC with CQE enabled. OpenAI Codex assisted with the
clock-path analysis, patch preparation and test automation.

Li Ruijian (2):
  mmc: sdhci-of-dwcmshc: Fix the minimum clock on Rockchip
  mmc: sdhci-of-dwcmshc: Report the core clock rate on Rockchip

 drivers/mmc/host/sdhci-of-dwcmshc.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

-- 
2.43.0

