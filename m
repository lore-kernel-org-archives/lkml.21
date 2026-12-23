Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013817;
	b=huTUNxF4xtdvL/TGeK3Uf0oLEH3At+zwSU14NospAJuKIUlPk1tX77PMMkimzdcd8ROp
	 2Hnq2xqgPN2Et5tWxp4qEv9khkGyh9tWPOX/PysWsglEkjKg8cqCG6Dh6btXc14kR5mj6
	 5tgdf7Dd557by/FJkOJrj3gqwbJ/LTYj3ljPsSkA/ylHBZ8w0Ip3Gh0BcWj+OrbzBOSDU
	 hkxIbF97eYAJsFyaDJpucvwuYCrk8D7Vx3HwHCe+2XcyQ/mwie8qUqNikNCQDxJ7KREdR
	 bsMHVH5IIDIqz3Rb8CNUhDiwXx6/VUzhk4qccHgg9z5NGx+3dz84C5sP/FtWlrcFwQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
	b=NRHxsyi+7qR/vgv9oP4Y8uldDVR3ZkU5heiH0pIR/6pbUjiDYyG0+V7z9gqiagAxPger
	 sgaz+N90ETSZdetgQd4hockpFixlQjNp86JdS0cLj2QDX4diOncwiloJIOv9yvfdY2/vH
	 Gba3jzapEzwtzHM3cnbTssr0dMJakVWDyeLkeedkIZz88IAm5wwtFLx23IzAg282PTujk
	 QXYLCpoz43Rez9oqYyOLUBeV/C2vWTiUIY29zC+x1m3TfzxF3cf54GxoaVKqpizhdE9VW
	 06jGlmQ8GE/YaYmrSk2/MemLRuY2ljMnvhWOnA4Om9rtbgY1nt1AOtyI5DY68zXL7wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIdJA9wj;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6AF606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6AF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIdJA9wj
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1075368f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013815; x=1798618615; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=lIdJA9wj4pXnFqeHVJXcp8ebK76kcE5FfOqfuCdVHYyNFhJ9wBxRaMasELGl7IOqab
         xYvdMgEiJfwLNXGpWCqU01TICQiem5K5oJmm9jXe4t4kFLCxHAZfyxpv8EwpNSFC/Ag0
         Kyj9tgDq6jVrc0CXaXH6ZfaEWetXhg0ntNgtUNYC9rlBmw0gNYdI1179DQBhTej9sp/K
         zNFlcGw4LQZmstlLyqX73bq2O1IJinTB3ykjhKsyb04CGzcbm8vIwsAVEu8OQZD4/H1q
         QzVmLvZ4OdzSx/WhAQfYZT2JxHyfZvcVIrzmKQ+675md8ipjCchkPgT5D73tJzbbMbmK
         eRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013815; x=1798618615;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=ycONOUinQtpnnwSVK7aSVi0WFldM0aYUNHGzkO1PyC7S/2cTW8sWPDq/AsBuEZ4Dqn
         Et2WPtCl9Wue1BBKj+jM/VGjPmCj+X11if4XNzOtaxwmi/TafaMBfNh/xniM8IFLWLAV
         fxudgOei04aTLr7mrzBihG9Rg4GEZWoo0F91ybb13nyZGnoD7et3CnqloCuGynDgpxnU
         o+LLMFK1QdP0TepLM+ZsbNLgEtvbqU1PjUOdbIOJ7gjIKGfCGYp4YOEHEwTetQhKnM1+
         CVY3XNAHQb1RHapDuEbGUzq6Up+GSv2iBjR7NHK5llolMIbg940Fx9tCIZP1uTgSYze1
         DV9Q==
X-Forwarded-Encrypted: i=1; AL+hErE+o4CfvBNsz26WynnHnKtgG/48HkcFcvj6+C/dnnUnQsxTGhEi4+PxEO/LVsjiatx+SMzP9LsnEmJoTco=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgDFaq3CzMD8pGNYiaGhfpUB8OarhEmS0sFIStLaIp7u6Cx4LA
	wNRcz7ey5lyJeOmFnFNmpX2uR8Zv5rsR5+2QQ/9ioIORavBwXfnv64N1
X-Gm-Gg: AZFdTZchWssXioLsqcAOpSKw3V70rDOLOU4c1EVljur6zuUhyUdSGs5r8lMxiLWMKLH
	Tp5tz0NYOgP/EsgviUgx6uS9+LkO+pKXW7iWEEmdHFoynJOG2274D+AUnlFXyB65SqdigwV7hpI
	guQGlXk+PfeVZIwMZS/V19U6QlRjJzrUWYZ3FbF4z4nvF6WZOqXNbOnqBSYsWtO0Mm3PdETFZMv
	BkvJTJC1W2LgT+qy9u7jq+qKIG+rMiAUd8ml4RshCUof1YPm8pzXcouDzWncXGyCFAqYgfoOc/M
	mP6hnfVpIcC4YLvG7IZSJi/CUTsmsdVQfrOz5bB5f256DZxz47jrGyDmzsgQ+w40VpuJsZw2xj4
	z5rjAjXNp27aQv00SgKU/2J/xOMoUdvzr+bzQCy8UtklehhoMsNxa3g4YWi2wYgpE0zDZWVkVse
	/lYGxk+qamtjcG/c1Y5doNZ8qpcHLfbufn7MXdokO3ln7vqMEo5sSsu4sVUEKLrIZarqomKGGuf
	qtYBkH5zNTIn9pzyPylrm2tzrMFMEvmTFMufbhE9Y8OYbMYFY7Gx5Ik9yDsv1s/tKTHSltE+hTS
	izqRcUpircJ5yiP6zj2HR4/hOxnySUUmijDZ2toRH27iMPtcKZrM2nhiuTZDxUYRV1mjX1gRmI1
	rZgd+WR5g5dAp62nAAM4Ne98Ghj5uNMtj/FCnp8tvGXs5NFWuDqFFZX24c4ntg/eC4lGss44ytd
	0XL3yBwUJCUR1q3tAZ2yIWQZzuGng7HIt5e+Bocf2finar/g==
X-Received: by 2002:a5d:5f86:0:b0:4ef:eee0:2461 with SMTP id ffacd0b85a97d-4eff7a22829mr12201920f8f.6.1798013814931;
        Wed, 23 Dec 2026 00:16:54 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:54 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami
 compatible
Date: Wed, 23 Dec 2026 09:16:52 +0100
In-Reply-To: <179801381206.356402.17576132083309258900@gmail.com>
References: <179801381206.356402.17576132083309258900@gmail.com>
Message-ID: <179801381206.356402.14745574346755810526@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c..6e17c48 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - oneplus,salami-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink
-- 
2.56.1
