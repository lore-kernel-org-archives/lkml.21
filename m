Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800364;
	b=nY+Zd0f6STmS8NB5cCbL8lNQ5cJrAzojPJYSkCf/agMYE4kmkXfvU9qhCqRBdEhNXz6r
	 b6JbW8q3DwghX2GulK//bPgnLGvTGT/WnaFgjZhOLM7iZLZSHaKKPZfvniBg4ZfKAopoS
	 jUrkPvtzQO6y/zm+XHj50a0AivyvN3I038kqMLwZC9Z3kRx6P7suJyvqZY9NpEJODMaDT
	 XwQYgPLJSI98FrsqXHxIP0w/62egnJ6sVaEtHHQpDwRk2fNLO9bc9hTXv6nCPtTj0V6Iz
	 xtLMXLwTQo8xlwD1Xoly/74tkK/feTEmYAQ06tNJJkf7L+dtireb458zD9Ez4aPS7kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S7coD2IU51XEqW/oM07wxUYk+fnXQmQ2ljslR5ZOsEM=;
	b=b7fvDRiIT4qc+1XDSmT3Ume9Tldvlv5eeD56JM6+3pwdY8CjKP+LbYHAS8sbIUqLMVV3
	 t0v/fUL1RywPsryMaQZ4t1EOCQmkgexFyoQ6E1q2sO5stD+iC5e8vSxB05oAK255pfuWZ
	 bs46+1ACceU391Gsq+6dLaaN2O48cyqxRQd6KB++zFxOZsyY3PxdjCu+4jD5aWYpgkM3a
	 Su08DR5/GUPizySKJxywD06HqpIeRwy+Cu7kF7jYixdsEhsuB2ga4cI+ZVK1IDWUeIRB/
	 m3G3EkvXUrjFqjFS8OKnWQcp4FeZty5G+DawvUJKfsnqznsI11X+HSKXNUz1KPwXvTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTCYXs9R;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E3A606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E3A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTCYXs9R
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so3766825e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800361; x=1797405161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7coD2IU51XEqW/oM07wxUYk+fnXQmQ2ljslR5ZOsEM=;
        b=bTCYXs9RecQ5Zv08mvISlLlv57z6TurxcpNZ570pdQOj80oKEwLYWuU8ypObj1Law1
         gT3E94/mWQax9+Vc925bGyaGDljy5+N3TNzSP574tSv65BhgaGlvQiolqtFM6Za1qN7B
         JsDuG3jzCOtE0C3d2nd7qQqAgxhiIASmCVUjUSyowndpvpguh3CB20M6Q687TlhAESE/
         GP+jyVUC4BBmS3aKocOYXvoRt1tWQuztNYYHXIKfoiyafLLrRRvcR6UwDefF+Ege8mQY
         y0JTnMtyvYjmb/C5DPRh8WcCG5smP9RdZtyyfRMSOYkQ/GuusP6aSprYqNl6cSDOgJwF
         yZpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800361; x=1797405161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7coD2IU51XEqW/oM07wxUYk+fnXQmQ2ljslR5ZOsEM=;
        b=iX/HDzEueLdcC5dd6mGW+s8hF0padrNVSd/q5CxdCXxG9N2Q3aDK/C+UoVOaYxEZeQ
         hyksXuv7rCRR9dQfGgKX9bJrW86BEfkN8NT3oeEeq1PlC1U85d2SyqLjsKB3KjW47N0N
         FKW1p6X74PsNPY9YhV19yAHuUQHaUH3HxVq2kjdsaOq2LZ7w+GWs+b/i5vDOP2hD8XNf
         c3LywlSLevrMkvOfE/9ApPKNe+/G2HCS5bX2PQ5QpQPpL+ITl6HYyg1+Zd/8Z6rEMwQY
         T5PcbpZESipn02OgeMQkG7l3mhu7ts0EEavmeEr0DvatT0MsA3BmKQ+zRepmaDYdCu1k
         hWGg==
X-Forwarded-Encrypted: i=1; AL+hErEl8AYh6D1MAft6lPbsvAbp9LMSfxX4tMmncLtjy6FAX0WOUhz+fo2167WayVVX0z/Op0DSv5zc4rCP8Ro=@vger.kernel.org
X-Gm-Message-State: APuU4Z8P+QuQrtE+uI6USPeft7XROJaI5NpBffL0WRlbtrAHJeqkLkfD
	J8L5NaeuYaHXQvAdeyJ7zgzbjm0tS7bK7FaYMaPCGOaWU8Louswy+52E
X-Gm-Gg: AZFdTZcgDXqZExDhtYnraflX1xPrYbAdjTcjLiJ1dyQ6tpVMH4+0jvL822RuECDn2nr
	Gyr7rEvgt+KwkurDwUssxGfYV33ri4EYotP9C9D331yh8+boCC5oSuG1AtbEv+VL6GCKxT3Fv/l
	/A0K0QDl/oOFsroA7ylQC8coAIikGJ9iHimI1oPdIUPDFSd0Zi9kUbRk80dC7zADvUV+DEyY5lk
	+11ejkmOb4M9SaEfOL4hQpT1NAYU7R1gGwR4xp+hbu3/tVpNOSq6Uk0FfK3bwGwgFqc+iGlIp4G
	0KGFA7dHmgY+qYNNYHBQ847Vsh5+ILUk5Hcba4rsTHxnjzC6g/QY0LGtAAK4e+5ReTeLQC5XHJN
	KaD2k4Qc5pv4toPRaxnBJMMtixVtLbeVUNlb6d+VQJJTHhCDQcroGguUMcX/7eX++NqtmbZMZXy
	ZyqkIy9PkyPxiu3FO+zO6zHmU5hv/0w1jRKIpsRVHNKW/n0kaLdBDoj811xuXF/XELfhf5pegMS
	phdW6T13Pbt8AoVRHKsJHqsQAiz0kMz+lF/7qQfMVimN/pBDUNyBeXf07Xx26UTKy86Si0qrTAa
	EG8AW6rlihzV0F2zQjSSMGcF2LjDLqV4a8pttQRT+YamPhbLaz3C0Qjvb2THX+gvzYRLqNQvwao
	JJjd/RbSxUUKBqtTU0jBWrKQeoQW2d3Ja2aeh/bqdYFfpSzW7NqWFYmw=
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr33937595e9.22.1796800361167;
        Tue, 08 Dec 2026 23:12:41 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm12451905e9.15.2026.12.08.23.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:12:40 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stefan Roese <sr@denx.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v5] i2c: mt7621: rework cmd/wait OPs to support atomic afer variant
Date: Wed,  9 Dec 2026 08:12:33 +0100
Message-ID: <20261209071235.407557-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

It was reported the need for atomic operation on some Airoha SoC that
makes use of I2C bus. Rework the cmd/wait OPs to suppor the xfer_atomic
variant. To support this it's needed to do the readl poll in
atomic context and special handling for device_reset.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---

Changes v5:
- Rebase on top of linux-next

Changes v4:
- Split to dedicated patch
- Reduce timeout to 250ms
- Disable device_reset in atomic context

Changes v3..v2:
- No related changes

 drivers/i2c/busses/i2c-mt7621.c | 75 ++++++++++++++++++++++-----------
 1 file changed, 51 insertions(+), 24 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mt7621.c b/drivers/i2c/busses/i2c-mt7621.c
index e4fd2709fcbe..9d3508246abb 100644
--- a/drivers/i2c/busses/i2c-mt7621.c
+++ b/drivers/i2c/busses/i2c-mt7621.c
@@ -72,28 +72,39 @@ struct mtk_i2c {
 	struct clk *clk;
 };
 
-static int mtk_i2c_wait_idle(struct mtk_i2c *i2c)
+static int mtk_i2c_wait_idle(struct mtk_i2c *i2c, bool atomic)
 {
 	int ret;
 	u32 val;
 
-	ret = readl_relaxed_poll_timeout(i2c->base + REG_SM0CTL1_REG,
-					 val, !(val & SM0CTL1_TRI),
-					 10, TIMEOUT_MS * 1000);
+	if (atomic)
+		ret = readl_relaxed_poll_timeout_atomic(i2c->base + REG_SM0CTL1_REG,
+							val, !(val & SM0CTL1_TRI),
+							10, TIMEOUT_MS * 250);
+	else
+		ret = readl_relaxed_poll_timeout(i2c->base + REG_SM0CTL1_REG,
+						 val, !(val & SM0CTL1_TRI),
+						 10, TIMEOUT_MS * 1000);
 	if (ret)
 		dev_dbg(i2c->dev, "idle err(%d)\n", ret);
 
 	return ret;
 }
 
-static void mtk_i2c_reset(struct mtk_i2c *i2c)
+static void mtk_i2c_reset(struct mtk_i2c *i2c, bool atomic)
 {
 	u32 reg;
 	int ret;
 
-	ret = device_reset(i2c->adap.dev.parent);
-	if (ret)
-		dev_err(i2c->dev, "I2C reset failed!\n");
+	/*
+	 * Skip device_reset in atomic context as it depends on the
+	 * reset-controller correctly handling atomic operations.
+	 */
+	if (!atomic) {
+		ret = device_reset(i2c->adap.dev.parent);
+		if (ret)
+			dev_err(i2c->dev, "I2C reset failed!\n");
+	}
 
 	/*
 	 * Don't set SM0CTL0_ODRAIN as its bit meaning is inverted. To
@@ -126,27 +137,28 @@ static int mtk_i2c_check_ack(struct mtk_i2c *i2c, u32 expected)
 	return ((ack & ack_expected) == ack_expected) ? 0 : -ENXIO;
 }
 
-static int mtk_i2c_start(struct mtk_i2c *i2c)
+static int mtk_i2c_start(struct mtk_i2c *i2c, bool atomic)
 {
 	iowrite32(SM0CTL1_START | SM0CTL1_TRI, i2c->base + REG_SM0CTL1_REG);
-	return mtk_i2c_wait_idle(i2c);
+	return mtk_i2c_wait_idle(i2c, atomic);
 }
 
-static int mtk_i2c_stop(struct mtk_i2c *i2c)
+static int mtk_i2c_stop(struct mtk_i2c *i2c, bool atomic)
 {
 	iowrite32(SM0CTL1_STOP | SM0CTL1_TRI, i2c->base + REG_SM0CTL1_REG);
-	return mtk_i2c_wait_idle(i2c);
+	return mtk_i2c_wait_idle(i2c, atomic);
 }
 
-static int mtk_i2c_cmd(struct mtk_i2c *i2c, u32 cmd, int page_len)
+static int mtk_i2c_cmd(struct mtk_i2c *i2c, u32 cmd, int page_len,
+		       bool atomic)
 {
 	iowrite32(cmd | SM0CTL1_TRI | SM0CTL1_PGLEN(page_len),
 		  i2c->base + REG_SM0CTL1_REG);
-	return mtk_i2c_wait_idle(i2c);
+	return mtk_i2c_wait_idle(i2c, atomic);
 }
 
-static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
-			int num)
+static int mtk_i2c_xfer_common(struct i2c_adapter *adap, struct i2c_msg *msgs,
+			       int num, bool atomic)
 {
 	struct mtk_i2c *i2c;
 	struct i2c_msg *pmsg;
@@ -160,12 +172,12 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		pmsg = &msgs[i];
 
 		/* wait hardware idle */
-		ret = mtk_i2c_wait_idle(i2c);
+		ret = mtk_i2c_wait_idle(i2c, atomic);
 		if (ret)
 			goto err_timeout;
 
 		/* start sequence */
-		ret = mtk_i2c_start(i2c);
+		ret = mtk_i2c_start(i2c, atomic);
 		if (ret)
 			goto err_timeout;
 
@@ -181,7 +193,8 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 			len = 1;
 		}
 		iowrite32(addr, i2c->base + REG_SM0D0_REG);
-		ret = mtk_i2c_cmd(i2c, SM0CTL1_WRITE, len);
+		ret = mtk_i2c_cmd(i2c, SM0CTL1_WRITE, len,
+				  atomic);
 		if (ret)
 			goto err_timeout;
 
@@ -209,7 +222,7 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 				cmd = SM0CTL1_WRITE;
 			}
 
-			ret = mtk_i2c_cmd(i2c, cmd, page_len);
+			ret = mtk_i2c_cmd(i2c, cmd, page_len, atomic);
 			if (ret)
 				goto err_timeout;
 
@@ -230,7 +243,7 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		}
 	}
 
-	ret = mtk_i2c_stop(i2c);
+	ret = mtk_i2c_stop(i2c, atomic);
 	if (ret)
 		goto err_timeout;
 
@@ -238,17 +251,30 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	return i;
 
 err_ack:
-	ret = mtk_i2c_stop(i2c);
+	ret = mtk_i2c_stop(i2c, atomic);
 	if (ret)
 		goto err_timeout;
 	return -ENXIO;
 
 err_timeout:
 	mtk_i2c_dump_reg(i2c);
-	mtk_i2c_reset(i2c);
+	mtk_i2c_reset(i2c, atomic);
+
 	return ret;
 }
 
+static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
+			int num)
+{
+	return mtk_i2c_xfer_common(adap, msgs, num, false);
+}
+
+static int mtk_i2c_xfer_atomic(struct i2c_adapter *adap,
+			       struct i2c_msg *msgs, int num)
+{
+	return mtk_i2c_xfer_common(adap, msgs, num, true);
+}
+
 static u32 mtk_i2c_func(struct i2c_adapter *a)
 {
 	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL | I2C_FUNC_PROTOCOL_MANGLING;
@@ -256,6 +282,7 @@ static u32 mtk_i2c_func(struct i2c_adapter *a)
 
 static const struct i2c_algorithm mtk_i2c_algo = {
 	.xfer = mtk_i2c_xfer,
+	.xfer_atomic = mtk_i2c_xfer_atomic,
 	.functionality = mtk_i2c_func,
 };
 
@@ -283,7 +310,7 @@ static void mtk_i2c_init(struct mtk_i2c *i2c)
 	if (i2c->clk_div > SM0CTL0_CLK_DIV_MAX)
 		i2c->clk_div = SM0CTL0_CLK_DIV_MAX;
 
-	mtk_i2c_reset(i2c);
+	mtk_i2c_reset(i2c, false);
 }
 
 static int mtk_i2c_probe(struct platform_device *pdev)
-- 
2.55.0

