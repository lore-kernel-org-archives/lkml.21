Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280550;
	b=m+M4aU+1gSfoCA11rXo7UljasCNOZj6jEpU3OsSr8ztAIUENAiuyn1DdUEG3aOt/Sb0H
	 pqfh5OO+3yuUOlBQIQy22UiFexVyyWShQzlrebes2nAt2J0Or7OK0rSxhRKq+Ji+7Dfob
	 9ftVldYwLxuPKft0I4AvQvoCSpI5RmMJP2z+y8kQRVQDQa0D6pc04LVDsHJDaY22oaDoI
	 00DVLIgLLlUgKdwV5QQeUslPf2NhqJBgvSead5PzcN9Y+iY8zeGkQDpUZeIwpN5OTMbVF
	 ItymYuHqTLUxY9SCx0Oqw3Y9dxGxmPDHeOpG8HyS8utmT7CaYolSQuBrx4VcvvABUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280550;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7b3izGe4e7k+J3ptJDW8NRtppEOc82jkw2FsNCAaITA=;
	b=ouEQ3F+5FoNf/p1LC+Y1It26Z54MTiQR51hNdNaHtLAojzZCjSCcqBzq/8ciEma9u5M2
	 C97nehIuwalKrvkCiyX4NRSfTmzBmVeJK9H4GlxPcI9b/emJe9eQsGpTHEV8kiOU5fTpp
	 rImt6nnpkmdPsqZmdP1yvOcDy6VmtzOuydujk/HLqh/bQe3E7jLH5u3BID7xym+yaadWc
	 XQra+xWPkx89U1TzEyt6RxY/cBOAaD4UsWMFNcN8SoBHMcZd5+oy7XuUpoGbXNiLL9Nd2
	 2EruXC0nSfxStTvbV/1uS98iHkkVbz30SUJ/LI/4kkpgXp3ziG6mTviQtIYTttAjtKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kqQMpGDD;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65C5C606A32D;
	Thu,  3 Dec 2026 06:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C5C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kqQMpGDD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=7b3izGe4e7k+J3ptJDW8NRtppEOc82jkw2
	FsNCAaITA=; b=kqQMpGDDd6tsGlZIyIyZCrbgYCMSVb2rOAGtY12DxIkD77iRAz
	x6EwufcSR63mVYIkEdQR6EF2hbmiTU23aFwZNXLiFLMENH2jMwS4zsahFG6ufjlh
	Wf37GGPzptlJcDGySm+7qj0MdUQKVGWQiJrh4gF+ShATYhmw/S46jJTlE=
Received: from mt7530_v2_final_03.eml (unknown [58.206.202.11])
	by web4 (Coremail) with SMTP id ywQGZQCHSAbNEBFrk3J4Ag--.23689S2;
	Thu, 03 Dec 2026 14:48:45 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Chester A. Unal <chester.a.unal@arinc9.com>, Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>
Cc: David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 3/5] net: dsa: mt7530: register the GPIO controller last in setup
Date: Thu, 03 Dec 2026 14:48:23 +0800
In-Reply-To: <179628050300.1224.11499384961750115678@mail.zgclab.edu.cn>
References: <179628050300.1224.11499384961750115678@mail.zgclab.edu.cn>
Message-ID: <179628050300.1224.1177004205751897262@mail.zgclab.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ywQGZQCHSAbNEBFrk3J4Ag--.23689S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw4rtr1xJr4UXFyfXw4fXwb_yoW8Gw1UpF
	W7Za4SgrWktF4rGa48Aa18ZF98trn7GFy7C397Z390vw1ayrW7Kry5JFy8ur17GrWxGF4S
	yr4fZFWruFZxXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBGb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r47Mx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8
	Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0x
	vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jFKZJUUUUU=
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAQYKD2sQnBnyyAAAsG

mt7530_setup_gpio() publishes a GPIO controller that userspace and other
drivers can use immediately, but it currently runs before the FDB flush,
the last fallible step of mt7530_setup().

Move the GPIO controller registration after the FDB flush so that the
controller is not published when mt7530_setup() fails. This matters from
the next patch on, where a failed mt7530_setup() disables the regulators
and returns an error, and the controller must not be registered across a
failed setup.

Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/dsa/mt7530.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index 17c62b53ca06..e784123fb79c 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -2594,6 +2594,11 @@ mt7530_setup(struct dsa_switch *ds)
 		}
 	}
 
+	/* Flush the FDB table */
+	ret = mt7530_fdb_cmd(priv, MT7530_FDB_FLUSH, NULL);
+	if (ret < 0)
+		return ret;
+
 #ifdef CONFIG_GPIOLIB
 	if (of_property_read_bool(priv->dev->of_node, "gpio-controller")) {
 		ret = mt7530_setup_gpio(priv);
@@ -2602,11 +2607,6 @@ mt7530_setup(struct dsa_switch *ds)
 	}
 #endif /* CONFIG_GPIOLIB */
 
-	/* Flush the FDB table */
-	ret = mt7530_fdb_cmd(priv, MT7530_FDB_FLUSH, NULL);
-	if (ret < 0)
-		return ret;
-
 	return 0;
 }
 

