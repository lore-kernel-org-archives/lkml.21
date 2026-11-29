Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959911;
	b=UKz75dxXW/PZmM40UrrIk4QfunYUl8qyLZKoIIVPnf10a9UpagpMtzp+kp0a985/+s+d
	 unWMSYYrhAZRgPXj2EKt76TqJ5Vt4LYHelIv4dAJYnVlZyd3bsbquf5b+BYwt8+MlCpA5
	 csk9NjJZYOY36Pfx+Vgbz9V2HB8nN6JDMPXSWdtpqy/NyrHhhzrTYWewkTiPTSuoH03eQ
	 p+E7ZMkzpQ+IC2uSECCIAfGqyS3xcq4np33n8cyGnsyujIIqL6gG8GaNXbD6XE2E+L29f
	 F+Ue0SOg+CtLma/twegqtBv3XbOs0hWZs1HuVe8ST/9k7CPCu4WM+ju2AxtsunjLIbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959911;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ujeNeJOpE9EgWvuzcYECM7RUCCaFaMW5qYCT2r5ELcg=;
	b=AkmWm0o3dw7TobiGGE6DGMGEA6HjerThKcwMNQMZ5gLLRxUYtjX+WjUTMhPFK1IMiksC
	 Sw/O9xh4VDdc2qPI9yqj0vPgxRcGxboAnTPNn/4BgHpBZLz2JsW+TaUtyiaAqfdT1msRK
	 S+6Qiri6TBfYclq0+YAyFANDbgHwSyIqNrtLzgxG4LOSP0Px9fiqRpsFT9B1V3zVQeoBU
	 Rjaj1cBUhAyUH3WJAM9U0v07lrhnTTWJs5uKMd+lJB/9VYMMTUryZGI12C0dD3qou4xPm
	 ZobxwLIbAmz5wX1Ge2Ace0yFRQyPCqquxNNu9HAznRWOaxtPbl6jml7iwiuFpsXMYKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TIel+j4+;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401A4606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TIel+j4+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959906; bh=ujeNeJOpE9EgWvuzcYECM7RUCCaFaMW5qYCT2r5ELcg=;
	h=From:To:Cc:Subject:Date;
	b=TIel+j4+okKSXMAs7bvQ2qYeXJoK8EhDdph6EL2O8GNqGbCGumbrb3egWIe+KUXNJ
	 PVz8BZ6cAgLXdIFkBHf9yznFMpeU2K2J7VVt6j3+9jQhcGrX/RcyRqo8K3ejDOl2hF
	 y6xcoW6e7y0VA1m8Op0c4GHzWHRPnlzHAFZsqvuE=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id B4392433; Sun, 29 Nov 2026 21:45:03 +0800
X-QQ-mid: xmsmtpt1795959903ty7e66u44
Message-ID: <tencent_96163941EEE8A6382901B2FEA2549AD41B0A@qq.com>
X-QQ-XMAILINFO: OATpkVjS499ug4E9Ijh6GyykAbn2zOHAADxdP7p48evh6k0NaCr7rmPbdy4EhT
	 9Ftmrg1q3dv//gJyO/BugtfkIdVXqF/5Zhn/xXWZXhNlLcBAToBQwJ5xJhcdtRf1ax1oRumK5LeI
	 XsLxpz1sLfrvdnDOrmHx5zMGe8PHk39SHTnJD6kvXVJLjw/V/plb8eHX+0SyXZ8jCv163IGfq6zF
	 wRCq2JJYfnL27Zt6FpbWCc3Kv+CWxRiie7DhxODa2B6fSwYvFLXxph/R2xI4nL/Qqm6y7vZLa0/N
	 nN94FNVTCezRziDdKJRsEc1vwTWgUk0EMo+jfcLbgS5HoF2Pz9t4LtvYaBf1lcynVc4XEXzTMAB7
	 UA4WdvkgPoB4OERgTGvM1Uo/o6ydXz4LJCyuGAknO8OUOakYAf3jQYhyb8ZxzHL/KzT4bz6Q6TYF
	 P+7NrGJi8NeOB98xN0ZLWDlAdI0t/BvlZaqsPJw2d8akooQbE1TXObdR+ghfPB+ubQYIhUe8vR1E
	 UnhHNDP71iIL06DtuKu9Msfg568KPPq1Cp1PENyFEfzTAizsRi3jTI6qxLaVAfJHVSCZxLIxe6hg
	 k7dCMwO82aGYtgcile94YC7ytIg9NmK7vlU5Eo2ZkO7i5zvf2yJdqywNNdbBRJ9HaMXQmdmOb8qc
	 gVLCPvD1OnRCRnlEGXBjpLs51hg+++icroN6jpf4LuXGrLccHc6RrB7h5hWhsdYjeZy7aLFrS4d7
	 JMFLcHGqkc8lhsItYjSszmJmSDgkTQM6Sz6YJ/qRuXLnmGy/xXSpWsCKy0oSX57cI2xayvq5/nsl
	 jQ041Fq54Ft/S9oIV1Pko+4VQih52pZFjKXvmO9Y7sGfxJIVWshKpGHAEAKdc9u7KJiEB3wcQ4xY
	 KXuLVfo7v4BUUCbI9EkRS8Pc/4Wk5jq+7ioLW1S08sp10ql9GNIL1uFZ6rSSDn4WQ967CPBprcIQ
	 qqjk4Oom5oFJeqQgNrDJ8Pu9jeaspQq3BvaTUokNf3MORlREGHJAweJyOsKawm0Ws2/pN8cgo+ty
	 x5ODvNCnjrGf8LN9kKjXfAqiXGJyNOpkpr/3nbppXEDMBI7XoVKNqIGCZe2NE=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Jiawen Liu <1298662399@qq.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: fp9931: handle no-PM cleanup registration failure
Date: Sun, 29 Nov 2026 17:45:03 +0400
X-OQ-MSGID: <20261129134503.1622414-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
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

Without runtime PM, fp9931_probe() powers the chip up manually and
registers a devres action to power it down again. If registering that
action fails, the reset helper immediately releases the temperature-enable
GPIO and VIN regulator, but the ignored error lets probe continue using
hardware that may now be unpowered.

Propagate the registration failure before timing setup or regulator and
hwmon registration.

Fixes: 12d821bd13d4 ("regulator: Add FP9931/JD9930 driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/regulator/fp9931.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/fp9931.c b/drivers/regulator/fp9931.c
index da0f5dd87f2f2..280aadbec2421 100644
--- a/drivers/regulator/fp9931.c
+++ b/drivers/regulator/fp9931.c
@@ -464,7 +464,10 @@ static int fp9931_probe(struct i2c_client *client)
 		if (ret < 0)
 			return ret;
 
-		devm_add_action_or_reset(&client->dev, disable_nopm, data);
+		ret = devm_add_action_or_reset(&client->dev, disable_nopm,
+					       data);
+		if (ret)
+			return ret;
 	}
 
 	ret = setup_timings(data);
-- 
2.34.1

