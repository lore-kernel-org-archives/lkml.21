Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911110;
	b=CNUiBl/Dmt9SD9sJU0z9PzBh+R+5ffVKkjxNS6SKDl41VocWSUV1WLaTIGJy+5Y9fioC
	 6TiusSNRzQ3SU9YX2PqqXX03OxS3ToOpD4hmQcGrTr5EKkVFoO1Dw6V8QMshci1YVF+AR
	 TM/vWs7XsHr4w5fE79rnOitEs99t8pX4tGlrC3taicH2ob3qslLUUREAaIExesPFhJ3Hr
	 Eq/tr5QKmfQKvRMbiXbFZmgVSbiqkcojOHHw1dho8YvrH8fuGuiVzUonW2M+5BzQdW88S
	 U9ix9uGDRRmS50kCWVT2RRnI5yp2C++SrwelV7xGSA/20EhNvFGbPHBrQQb4FAOsNvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7lPi0KxMLIPUr5WoKCOazOl+vDJqjdA4RgBNd8KBUh0=;
	b=wlrzYvyK/r+hjbiVGyll2XJ37VYRn+Ig7TrLxoe3IX1bU93p/o1wPQjvlgy5eudFquq6
	 s+pSCIPvpWY+J7D1zQ2wMWeAcqcHga8TGgTaiudOfI6hsJNQ/8n1uT5baictiIXky15mA
	 X0TYcYPjMuEIwSvZr0HY4OtUAzkonCrM9Pk8I+1bnYt4FFpZUlCSLuaTIumJt0xcFgo3F
	 o7DUTWZHfHoiYDCXw4J5ImbN43LywqfzZcWJ92vIisg8ECg8jTnPot9naG22ZMh6J61SH
	 0AGm9jL0r32OnYyAKewj3wJ8Bt3Q+yxZSnaQPsAVWFzMrJo4G2vOTWZKXn+VUv2iNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8yMW8Vd;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1D1606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8yMW8Vd
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so15051085e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911108; x=1797515908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7lPi0KxMLIPUr5WoKCOazOl+vDJqjdA4RgBNd8KBUh0=;
        b=s8yMW8VddLLRrup36LjbmZg/ELFGiEhq262MFUZePkOL5tYT2XbriN5bVp1XtyvDdA
         oQIfbLEqvw2v85mXXhoVh7JdYvD8Usm1TqFXB6P+uJTbt7htV//5pbibyBCz+t8mE9Yh
         B79IoIwlTLzTrHPi9ZBFOSbo6BhtrLzWAzQo2mezAItQfYIz3bl71yL+rV5UAvBht9u4
         nNQIZG9lgrFmzvIVob2B1vkrfMoRsSteIxKhjgnO9EA2ovBBN1ka/hphUSChbI1GDdFW
         fM9qX76k2XtUQdmhmrYlfNn2ApdpK/BZzVhxFRmV8Hqi2FHfpZvOvWshZ9j2ePTdRQ0M
         cR/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911108; x=1797515908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7lPi0KxMLIPUr5WoKCOazOl+vDJqjdA4RgBNd8KBUh0=;
        b=xEMyzfNEA4LYOqjc93UfUDNzCEdO3nKhURvTpaqmzYc7KXK+Pxc7/H+P8WlmjDYcdk
         3l+/ez/I/XUnJRfj0MbvkTB7xshRgU473YKzDIgkCR6BbpUrlntRzXe8JJrqJw0k3cKY
         6H4QK52F1l6isFWQXJVQ/r/UmZoW3v7xrtUIpVXywEd04RlxK9Z+WMpplJbB7WyjbjXv
         /djafd2HAP5ucOD/JsR2kU1hbbg9NyJb59zc8Xtygpdx3aWZaLrBOdYm+1ARefn0y4zM
         gWzMQMFdeyVHupsm/3UlGzWFhL/IvuXfF31ocBC1NW5s2XKmuyICec2YMwnFfvWept9S
         cnVQ==
X-Forwarded-Encrypted: i=1; AL+hErHreU7nUBe6b5oZrGQ79dSZ8sUMI4Qar/pOT7SH1TneeB+LTmMBVJyV4bs2+W/Ff/TYJBfwZBAbs0CTfBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HKROe54niFYqAT5O0Sb6IDxV5fXJD0YI0+iIqb/FqKCTRrTyc
	3vOG7vMvpuztHWNH7pVvOOVO3QSSAAgYKtwU+Jz0OJlhwbbGWdXHL4g9
X-Gm-Gg: AZFdTZeY0xq68TkgZn06XVjTabT7QoKPzbU5hEZ+fVuon2ufo17j5C4BYNH6N631GlG
	FqjdVzP6ZU0CyqlKc62kPEpbRNic3nrm8OIGlfpf1e5T1l8s8LM7WoloxZ1/zlT7GZ1cYo0hYhv
	AJvjl/sW/mt2sBm+ByWpX8PTiHlxNGolifNRAWescYxOB9AVhD2oufaSMzQzhHKraTL9rf34TQS
	dWiEYzRyt/oK8XURwiKpbhEQryCycwirlcAvBL/v01QRTQrpP4dkjCvYyIoK7YGRAqE3n+Ynjvv
	tvunCJCfubLAAh9Lpylhvj4Mr//IxpSZqvWPVW/bkJrezAw9dlA53drq3a0AEInKGcb0GEX/R5U
	EbHqp36rBbhOIcKky5pNF1e1JqrHJMz6xp7YKWLOX86sWjiANkDT5UpSqvK/w6lsLeHg5a3oJ46
	HhXIm77Ylhc5DizEercce4LYmr38wgOk9o4wHmkz9nPUQNn0MID9AXLN29R0DlxZZw3fnW+TLUH
	eh3dqMm4KNJkVUFQkK4ckPRmAzdTDGEZnKanbpVx9Jx2vFeDSqhcPKDNUn/bOp0As9Z3IUVRpIH
	uU+Tc/+HJ4a+vGOy4Yo0+q6GkiMLvgDK+DZks8Js9ufXKWdT2MrSRd7wBQebZSvDRkzGJdSi+1Q
	4/ew=
X-Received: by 2002:a05:600c:8718:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc0ed3ca47mr119331945e9.32.1796911108308;
        Thu, 10 Dec 2026 05:58:28 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm26185425e9.3.2026.12.10.05.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:58:27 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	elena.popa@nxp.com,
	cosmin.stoica@nxp.com
Cc: patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 1/2] ASoC: wm8962: implement GPIO .get/.direction_input callbacks
Date: Thu, 10 Dec 2026 15:56:26 +0200
Message-ID: <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

The WM8962 codec provides two GPIO pins: GPIO5 and GPIO6, which can be
used as inputs. Implement the GPIO .get callback to allow consumers to
make use of them. Also implement the .direction_input callback to allow
consumers to set the pin's GPIO function and direction to input using the
GPIO API (instead of gpio-cfg).

One important detail to remember is that the .get callback will not
function correctly if the input pins have debouncing enabled and DBCLK
is not enabled. In particular, for MR-NAVQ95 where GPIO5 is used for
headphone detection (LOW = unplugged, HIGH = plugged), what would happen
is the get() function would always return 0 even if the headphones were
plugged in. This would happen whenever DBCLK wasn't enabled (or, rather,
when SYSCLK wasn't enabled since DBCLK should be enabled automatically).

We might be able to get around the aforementioned limitation by force
enabling SYSCLK before reading the pin's state. See TODO from the code.

Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
v1 -> v2:

* as discussed with Charles, implemented direction_input() callback and
moved the offset check there. As a sidenote, since we don't have
get_direction() implemented, user space tools might initially report all
GPIOs as input. I believe this shouldn't cause any harm.

---
 sound/soc/codecs/wm8962.c | 70 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
index 1832685aca40..8023ac36c83b 100644
--- a/sound/soc/codecs/wm8962.c
+++ b/sound/soc/codecs/wm8962.c
@@ -3505,12 +3505,82 @@ static int wm8962_gpio_direction_out(struct gpio_chip *chip,
 	return 0;
 }
 
+static int wm8962_gpio_direction_in(struct gpio_chip *chip, unsigned int offset)
+{
+	struct wm8962_priv *wm8962 = gpiochip_get_data(chip);
+	struct snd_soc_component *component = wm8962->component;
+	unsigned int val;
+	int ret;
+
+	/*
+	 * only GPIO5/GPIO6 can be used as inputs! Note the difference between the GPIO
+	 * index and the register offset.
+	 */
+	if (offset != 4 && offset != 5) {
+		dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
+		return -EINVAL;
+	}
+
+	val = (1 << WM8962_GP5_FN_SHIFT) | (1 << WM8962_GP5_DIR_SHIFT);
+
+	ret = snd_soc_component_update_bits(component, WM8962_GPIO_BASE + offset,
+					    WM8962_GP5_FN_MASK | WM8962_GP5_DIR_MASK,
+					    val);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+/*
+ * If your input pins have debouncing enabled, then make sure DBCLK is enabled
+ * before using this function! Otherwise, the value returned by this function
+ * may not be correct!
+ *
+ * TODO: can we work around this limitation by force enabling SYSCLK before
+ * attempting to read the pin's state? Is SYSCLK's source clock guaranteed
+ * to be configured by the time this function is called?
+ */
+static int wm8962_gpio_get(struct gpio_chip *chip, unsigned int offset)
+{
+	struct wm8962_priv *wm8962 = gpiochip_get_data(chip);
+	struct snd_soc_component *component = wm8962->component;
+	unsigned int val;
+	int ret;
+
+	/*
+	 * we are forced to resume the device and bypass the regmap cache for the
+	 * read operation. This is because the GPIO level could change at any time.
+	 * Remember that the GPIO registers are still marked as cacheable. This is
+	 * because the configuration bits and the GPIO LVL bits share the same registers.
+	 */
+	ret = pm_runtime_resume_and_get(component->dev);
+	if (ret < 0) {
+		dev_err(component->dev, "Failed to resume device: %d\n", ret);
+		return ret;
+	}
+
+	ret = regmap_read_bypassed(component->regmap, WM8962_GPIO_BASE + offset, &val);
+	if (ret < 0) {
+		dev_err(component->dev, "Failed to read GP%d_LVL: %d\n", offset + 1, ret);
+		pm_runtime_put(component->dev);
+		return ret;
+	}
+
+	pm_runtime_put(component->dev);
+
+	/* mask is intentional! We (ab)use the fact that GPn_LVL fields share the same mask */
+	return (val & WM8962_GP5_LVL) >> WM8962_GP5_LVL_SHIFT;
+}
+
 static const struct gpio_chip wm8962_template_chip = {
 	.label			= "wm8962",
 	.owner			= THIS_MODULE,
 	.request		= wm8962_gpio_request,
 	.direction_output	= wm8962_gpio_direction_out,
+	.direction_input	= wm8962_gpio_direction_in,
 	.set			= wm8962_gpio_set,
+	.get			= wm8962_gpio_get,
 	.can_sleep		= 1,
 };
 
-- 
2.53.0

