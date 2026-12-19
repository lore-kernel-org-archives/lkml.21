Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719589;
	b=tTVFIclc4RxnlN1OeciJwf39HdEM72AJOW9maqjGQMu40USyUcih+FLzv3JN4GckYt4q
	 qBG2bw7W9C49UxP/o8JILdceEkassXInckSjQcoq9mEyJbdaBiQYSELhq63QrWXXCOjES
	 nChhKbnVbA1MzLiKgZogK2++G1tagq+TI71953BRhy2xT4/t02UbC7cdzWxpuqGU47n56
	 O9jh5j6WV+V6z+JmUFEr8/q9QkTQZdvjjkjd0wa0NWHPodX+KjFaTNWvmjMKp4qcBCPXW
	 SALknC/KsFHJoEZe3NAyd5jnpvgk+7j+pEy7ZLyBWJeHBre5fYfUCMq3iIwtjYBLMNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AwA+CNyg63cZoWpJoTKZyoMnu0v2hO5gHc7qMS+ID5M=;
	b=fz9mkP+FBJtA3FCd/RuhDdKj1AT3ArAMYuZfuQGBRr/UF7sIpB6NpveBt8pTv97ruley
	 tZ6KsJ36EZ7u71fYkP5+VjkRvPcimwW46MuXCSK8vA/fPZ4hweAhuchUcGzlgte6nvja2
	 YdC+sR/vk9G9elFAo+ZLcEwSsskTsNO/1mfh13tQ0oodkcO/1HDOjP8Ng1t+VphaWJEQe
	 jOwlpm57HKO17Vy3NiQKZ3dSwbV3Lj/tUaqDHa96iVpLq+3V86MsAeKxhjP3qh4LkhdwN
	 IdQlpSjYJR0qIR5Ya/PyFjxqHrGzVAuD7XtMVi9oNSp2EnJBK1hrO8K1suhVWlvqgIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IZhU/+lp";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533FE606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533FE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZhU/+lp
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1574055c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719588; x=1798324388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwA+CNyg63cZoWpJoTKZyoMnu0v2hO5gHc7qMS+ID5M=;
        b=IZhU/+lp63/p/MPva6wSp/VW+V89O04FAn6ygxWSK2l5EUyHYCyxWuFoTGD1tVzSJ1
         VLTvYmvPaLxMxpzeEVuLX8lLBN5d/dnpUwHJ/DQBAp035HPa+ttlRWv5Xrzxtqmd6qIt
         T+1wo+lKcbqv47LSqmYY57HjW6YbwMvSlQUuIXO/jtNA7cg1/t+9Ad2EttqAajAag4xF
         uMklTbwGriTm8RdXkfQ7Me/9n4WpxkuA+zxeV5fIo9LLkBrUhxCtkvY2K8xFRxyQLnXd
         I3J22pyMxBpwoeZuvifHjpNrYKXV3q7Yi3SSB8O8NOxBszWhd25kQvUNvUVI/dxcarGf
         XeXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719588; x=1798324388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwA+CNyg63cZoWpJoTKZyoMnu0v2hO5gHc7qMS+ID5M=;
        b=PQ1knOqqlK6XLCEl8URzNTycRZlR379NCJ9CxyQf1jhVYZX+BQjFW6G4g75AGcSuKy
         nTntfPwBD+cGXKO12IawyShZu9Xoo3/uZypK5AwZubVALxUFrqa3Cslmcq/XhMY4pD7+
         IXyyt7Hxh5TLllbJoazuJcOPPqRtBMorTYTluk9kT7QVFoPmiIHB4GqWINYcIoSsBKEj
         4JgShvfYTcgPVZe61sDTK7OFm3zeiBGrShGKggvXpJMMHu/ftFGl00+2H2iaruaABkfq
         Xw50jG8lj75SQeZq7AeWQ+sKLwy0tjO2qSbMpgdz+ETXhf+UGTCIlIlbUrFSTkz4ZLA/
         mKVw==
X-Forwarded-Encrypted: i=1; AL+hErE+FVSBoxI7/GNzEKHA7SR2B51PfEi+OryJXpUXEDbNsWf+vpp1/prFPMD6ruMqy5Pu/E4YGuqIhh4PSi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLCKkdQHf9HNucADS5oPI9pqKRDMamtH5SFYWzAuwLA8pP6y/+
	+SrcFV0wc8s3f8drC472UjXn7sRU3x5jxk3UeqfbjHQj3ZkPncg5N+Th
X-Gm-Gg: AZFdTZdJkrpAdXzNFOmyw0nCHgOZOt3v3pUAdFeoaXp1NDqaFHwTPkA5/OO/HMdO3A+
	nzIVd341mNKxaLZcmWCkR2dkeKohR9Nw7auphkOQoUt+b9TuCHV4miR4QwDqMGc1rI+4A4ds2Mg
	rRwnVWm5H3zUdI570MI2xYHiKNWig2+majOadcV1BiEeOl0dNFTG/Comz+qZmUJCBIZR/X/ENol
	VNThazV43m0vBNNZEBC8U4k/kxiwTsU+XbtVpD9wcysylAEiqlYCW4+odIVgKVJZggxr6qH9zi1
	Rsa8YQ8s553ppA48p+Yo5yq3zQlrgzSD3bWCxE3cix8EYBhLEXX84NC9xIcizYUhrqFB0sA+PVH
	r2hVdgP6yMHrbLQEo1whiCCqhS2urS8xd+T+34FABUpQM1Be+Hx6Mcv6LwPcSVouZGWJjMazFsn
	JKIWYiTe0IQaNn/JLLyAaFLRERgGHAYwitPjxOD7v+GYUQ10PwFwO+UQ9IQ5SnihHTqFb8phYEb
	2R06ZjvSm33G5ETnlQbQa84JgiLT/arUbr0VNfDAVP29Ak/UHA9K/ND+Fd0W7SGK9W5fkVGUrPm
	9hT4ErM0chT1fwX8UDH4XH6i5OBRjzlbQEHYaQXhpVTOPxPGNg==
X-Received: by 2002:a05:701b:464e:20b0:185:33ab:4d55 with SMTP id a92af1059eb24-1c1502ddc09mr2805317c88.29.1797719588471;
        Sat, 19 Dec 2026 14:33:08 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:33:08 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable Iris
Date: Sun, 20 Dec 2026 07:32:35 +0900
Message-ID: <20261219223238.1640076-4-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219223238.1640076-1-isenasakujp@gmail.com>
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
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

Enable the Iris video codec and specify the Sony firmware image for
the Xperia 1 V. The firmware uses the existing 7 MiB video carveout
at 0x9bb00000, so the SM8550 memory layout needs no changes.

OpenAI Codex helped port the DTS changes and draft this message.

Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index 37747a72b..180f962c2 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -591,6 +591,11 @@ cirrus,gpio-ctrl2 {
 	};
 };
 
+&iris {
+	firmware-name = "qcom/sm8550/Sony/pdx234/vpu30_4v.mbn";
+	status = "okay";
+};
+
 &pcie0 {
 	pinctrl-0 = <&pcie0_default_state>;
 	pinctrl-names = "default";
