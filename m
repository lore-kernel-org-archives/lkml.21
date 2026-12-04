Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399611;
	b=Mj+arrIdkvnPjbru1skbBYZHo88Bk4RaPXFpQ9JTSP4xWSe7ip8TVeS0lxA3uAjFbEja
	 3MGXMc+vzJrXgWmIDDJi0bhBYsEvXkvH02LoY5ze29b+PPZexnrZg/MArAWxvZ5GMFcte
	 Xap5dvGiQG/8MOd4ECCLZqLISUaNPQPLrDvILLkLDYzbLLVj1FAO+c6nbp2ZM+e5Yi8IR
	 mh6t1WiI9HtfbaAjAb+dC8ib+TSiXkQJvJjsJ35esy5Je06pf1aIDcWxSvObpNlhjZ7rZ
	 jFzyFvkehNfRuSBoAKd3oTTVDWyUHOB4PPHsp0yBTSJHhK+xb86KM9uk/O6mK4kJUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lUWVeb9H71/Find7A0Onr1zG4l27UET8EpB+7ydGQ78=;
	b=tVZMkrEXU5abllJVPWnttDJ4NLh9TeodQ/4a2ZeJxHJjrOXPUQZfIZVGwsaUNk3uAUn0
	 j+8yVg518ktPR7PNG0ZvWW7Dvbv1uZTjp7BUSqXH8Q6v6rFhI1FGXR8lL9vTH8T1t5qN2
	 uotTE6k3CyjMRCuKR5/H7Di8xQTgTtWHYm7eufMVgaDtLWb2Z5/bGzoE/r6iycPHPEuUF
	 po/vOQvpbSy/25Ysf8vse/M8Z8/3f6H59tufevnp3wRJ05qPzShLCPbcJdfp5Kk3D8EY9
	 ZojAP7G8cYR2qW+szl0GLiAEbScuq23vKEeqlDRCDG79WBXR+461txLJqvzf/qLOZag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BPo4YLbq;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC18606A69B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC18606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BPo4YLbq
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4aa5833c263so884908f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399609; x=1797004409; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lUWVeb9H71/Find7A0Onr1zG4l27UET8EpB+7ydGQ78=;
        b=BPo4YLbqiWAqEHWxnHCRiBdwCc8JW2x1cQ6MURZCNMRLA78TJ99cYTJNtos2JWrEvN
         T5a3UVYLxx2byYIe1bPStz8pOZFvidFokiWKDdOsp/8HCANFODygNyw71Ruk2DHHPFND
         0XFXNE0ULY8VyiLtjF+8CACoarLJuZHXdCDw1LDav3mayFoe9f/mNQV90ZNvn/XWQatn
         f//bk3C6b7r7VbsSy5sapPTmFi3jCz/M4Kri/n62wl0As6WgZpOe8cy/LhNP7m1PRujn
         C0eF6dwSr7Ryg9Pc5UNRbUmnvbNeJc/bjsZ73en+g7onYl9TVbxczUHPhEHx/1Vyy4uk
         dhjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399609; x=1797004409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lUWVeb9H71/Find7A0Onr1zG4l27UET8EpB+7ydGQ78=;
        b=ADrRN4B915ea0gHOI/WbZDhyH9pqIJbPzysxeXqEZz27CdECjW1X7Xag+wcpdnjrFo
         Pf+lMQOW46GYROSjKgP2bbzoUIU5MUvBzywJ5C1rssOu2O/GHcESx2kfj4b/pa9jIonr
         bQDvbOcpdw4hAl51l+ihJeVOIJo6X31qcWeTRz9bvnp6EUs+hGVDl3J6ymASBsYoZ2q5
         QKiUVg47xXt+t4VZyrcuHiUq/IpNBrHeMKLdlDIAsSrdwHHNj6iX7PSv4FgDOIYiIAit
         9EAAs9reS6Gt4xo/7ltP1PGvSeYT+Ee2IODd2/Nb0Cc9l8A22Yer0FnIfAqqo0aAoMeN
         JJ+A==
X-Forwarded-Encrypted: i=1; AL+hErFDdMD3xF5cMEM1BbpK/vA/xYFrZYSa5nZyq10UzmBBkxzHOHL1rB2NDytb2+A/ok32WiuMerneVCTwTtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgu86BrRSBdGHIqBM6jDWbrv+PV1upB9+0/65kS7gS/YdQpBgd
	MJSYEn9mA8I5NrNfRK6Qj7c4fmsoVBZNBYM2hQ0DM6R8c52LXZ8T7LDYtKVv+cbQmVI=
X-Gm-Gg: AZFdTZe75LRS4FDwbZVljrncKMjumhGlOETnu6kTjNX9q3LFj/sU8xqjIx0vHOqgozb
	t4K/wX1lBYMItYPmlDRHpA+ljrAhjmfO+a1W3cKzGqA+bZnDw9kRM4ZSMMO9tiZ5qEmqfgMJbzb
	rb06LVc7DqAjLb0oO3+lKbL1650p80PGS6jUyKmXMDobgVnOQnEhY5e/T3o15ceLCZb6wc93dkY
	GoapLCyuE/RBtQceflwt81z5z6SusMbzOZY+wU0nWXIcLBtucsX8OJWY3iJeGLlU25np1YTJNSB
	8IlUmTOvtWWs2wfPPm+wl6rMxlBIsciAuh8hWxGyN/1LylM/4pg2A+zuxsCDK+YK//c9JaTMWSu
	oaKJrVVZWAHN/rSDKVuwD2qcRHbmGFsbJvk98NfuvdpxyFPcHegRCcOnqzpwTcIO3e37pCNwjBb
	uZuA1m8Qjy0UIiRwn2k0feGzocB5geQ5NhnsAWQ0ybYRHV6rpzLwiBQXfHEA+DMd6IFliwPQn6O
	i790tQxyj5QOuKXmrnr0yqPfUYXPSAVhDrK5XeYuo1+ZOkusieLUilJIUSERwxNimC9gv7RoX3V
	8Sjlf/o9OrsDWw2w/5wxfExdJxB27VMucJPdjLeYdWPEHfp7Yg==
X-Received: by 2002:a05:6000:d1:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4d1ecced5ccmr3555535f8f.51.1796399608904;
        Fri, 04 Dec 2026 07:53:28 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:28 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:15 +0100
Subject: [PATCH v3 07/19] ASoC: codecs: lpass-wsa-macro: handle the macro &
 dcodec power domains
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-topic-sm8650-el2-v3-7-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1340;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Ogvpq39isMkCt4R0DK/nkMfPZcXXRXfXrfWnaEbcUC4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHsG/sQyO6cc/leDUgd+TxtkzVx5S7jZ7QqAOEC
 YnAj1/6JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7AAKCRB33NvayMhJ0ROgD/
 9rju9R+y3o0yp8w0SngUB4+URS/YCiGXUjEH5s60Gxayew5a1osSYkgYlq4l/5l8J9nCNoecbe+GLn
 /U/fwbIml3ofLF2jxoM7sKJrtel85Te8T6ck5F4Ucj80qoe+fRYuGYLxYVepvnaIRK9ePFV1fzuM1+
 64rqiF01LhX5QV2PwQ/zq5C4Kr5f/3S9lcbUxqK9xZ8nensH0jHnihH5f3obsgZH5bpElg2jre6nbj
 Tnbfj+2wyR8eWRgzfw46OAiWPvCJJhVrgBGDBEAgc0uGxGks8BnnllHf0ygwibLO4/rYEBt5Tw1fJ8
 3q6Cf7Nz2avtv/9mUNxehF33zq+nlK4KIwWwBfd1q+d3e4LzkUoMCjQYynigFMVDP6gVCRbyEIgYsy
 NGaHXNWULYz7vh1qLsVaH2phVuxhO7L/ZJCLtnEzAbDTdG/dNfvTaMSJSKftWopXYx3hwkYLrQQSwE
 SUGxRzPMDCwTf1q1t86lWUPbw8q7UcE/fRWaOMyc+TB7TDcwlVr0iHWt6dfX3VLO7FAdYL7d8w3J+g
 ksgthUMboxSTvaff7rf4DEBnJKlDOQLGPKRZdyxtCShZtOeNa+S2wl/DXOITaEnkFKIMCYTByer2ZZ
 QeGjQgDC7XYG1GjyVSkA5zMD7owmGKHUSS4QNQxB/AAMBFN5pcrCeQ1nQagg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When the LPASS is not handled by the ADSP firmware, the WSA macro lies
in the LPASS core and audio power domains like the RX, TX and VA
macros, so attach and power them with lpass_macro_pds_init() like
the other macro drivers.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/codecs/lpass-wsa-macro.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/codecs/lpass-wsa-macro.c b/sound/soc/codecs/lpass-wsa-macro.c
index f9646d1c09dd..3a4decb478b8 100644
--- a/sound/soc/codecs/lpass-wsa-macro.c
+++ b/sound/soc/codecs/lpass-wsa-macro.c
@@ -419,6 +419,7 @@ struct wsa_macro {
 	struct clk *macro;
 	struct clk *dcodec;
 	struct clk *fsgen;
+	struct lpass_macro *pds;
 	struct clk_hw hw;
 };
 #define to_wsa_macro(_hw) container_of(_hw, struct wsa_macro, hw)
@@ -2767,6 +2768,14 @@ static int wsa_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(wsa->fsgen))
 		return dev_err_probe(dev, PTR_ERR(wsa->fsgen), "unable to get fsgen clock\n");
 
+	wsa->pds = lpass_macro_pds_init(dev);
+	if (IS_ERR(wsa->pds))
+		return PTR_ERR(wsa->pds);
+
+	ret = devm_add_action_or_reset(dev, lpass_macro_pds_exit_action, wsa->pds);
+	if (ret)
+		return ret;
+
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
 		return PTR_ERR(base);

-- 
2.34.1

