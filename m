Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125110;
	b=haNkuaOf1s2FkiPmwqKpYY5qBYWK6p6iYHSThNUKAIOIWZe8t4NU06Ca1LvQNervYne6
	 2XQXEl3XAu1SzHMNBC64isVG3VudED3SToCeybZw08jDNevW307al1Bia9p4jZN0TLcjM
	 ZruC+DWZ2eNu9tOWk8+21tdLnrtbgXw/UripF6ES6ECVzrMaDOYMnXXRAXMDUmaZBr8m1
	 OCvwphEHnnBNdZxQkm2or/o649ZceUpKHifgV6owxl3xOiCS20UTeYPY0ONPR9Zj/M47S
	 i3PKA3YaPVjPXEgGwjC9mqhoAdB6jtUWph8eg0N+gT+tCaG5U1wmwmYV58pkwVQyitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3vSdC5jGUzwjqvRGjc7c1oGizGXq5swNRp8+Gfx9Dik=;
	b=yWlF9bCT7rEI3PuWQfdW3XyGpgmmoShFip75M0B3WaCQF5m3fGbHcESKO1mlYifC9OZG
	 f7UJBDnUmRhxf7fK+M48drwyqDbBtH4Foah9/7Iq3FsPZS0jNDB6gdWDWcZugeZHb4xYd
	 toxCzVNJWSidy2fjoqMVGtZgB+jwUJS2j0qVgnbhXf66FMLSqcbCVjofcC4xEhDn3e2jr
	 JNs5bsHLWQko3gwD1oVIsgkBA9RYuvko7VRZ3S5RYLsla8hdsymemogDEkmiI+Of9dwCQ
	 eNaTg99dtccSLQWYxJ6fW3499g7EfKrlCLLxTSgCeDnr3ni0ROv/2s3kJyq8EKBUU1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtyKOw41;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3EA606A69C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3EA606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtyKOw41
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so2817582eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125108; x=1798729908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vSdC5jGUzwjqvRGjc7c1oGizGXq5swNRp8+Gfx9Dik=;
        b=VtyKOw41OmC+VmzZTwlb+6YB1tzHI67bnS+Iub7UmYlziiLNOR6vkFbXWWXYGj9qkO
         0I68mSZrsToOuEXvaYp5V/n4XzHoIXVwujT/mv3khIy8HWsMyP0hVo65pV3iFh59uW8J
         yxtxfRnXOoVul0McXb0Q99daonp2/V/Q5zakVaaOPDd6iogHoh9hFLnxVToCQKG4KVqL
         NjNrAmW1iwKx2FxUSC87d7ilk2QAr3xVWmay1z4Y+7WzKMnYSzFSeq7AHNAiiclMDodF
         rOqeHaZrTPftGmOQ90107rnVgiLdw0qxrH0IRSEKWr4x1vOjKYPDTo3rN7HAwohMbGoT
         /eBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125108; x=1798729908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vSdC5jGUzwjqvRGjc7c1oGizGXq5swNRp8+Gfx9Dik=;
        b=vNynjhL2137dnQhQlSrBlpxmiepsVL9dgzQZwzr4xm6VdxuNKNwHY8jLqMG+OPF79K
         a1mZIQ3247IDwTu+05m8ikFzUYzgOhKLr9OwG4RHt/oa5WuwOqmMpMMUVgz/V3eXcEC7
         4ETkQu+hRFFfsA/iHPqfJDKPHrdHxFEqHA9Vev5lC+lyeIqM2640fLny8JYkrXGiZp+M
         KsnXjPp5XiOd4RnWT6sHyHknfLQNTfZtJxc9Ns0j85Fbe69wGRGHC4cg8Jq+7qw4LQD7
         ylTsuXX/KATzICTpICqEawrA5m12toUXfaw95A2MJhs1NRE/6NXzjVTWY7sBPll5YhfT
         1IhQ==
X-Forwarded-Encrypted: i=1; AL+hErEFBgCFNv5SMCKP2EJCPF1ZVCut9d74phsJSeRfR476Y8dTKnaj+ToQPz/NOi4R7R9lwHSCUqQjV2syPfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEslTmG29ldpiQTYmJ5I8JUt79/JLNt/w5vHkVx/eSvU578CChK
	GjR8t3EW2jkXQPHu4fCIX34jaZZzyht31bV4aZfW76l34grYpPjOwz/O
X-Gm-Gg: AZFdTZcsOxu3ZfqG/oxa/oUePjC58kslYyVeZzQbIqyZREDODArPR9+76rYFZMx9wuz
	1pb/Ub3iCCT7PJNCWxTa/HCXpvHhzTB5NPcEIVHWdaJs/TysWwEbVyf75psf49o1+5CH32adt2N
	qxkK7rMrHHp8drqedVESrMV7Qq2WbbTkHixhCp5m9j7pvZP86gjqnuFHgfR3VW/LmQWcmD3dqEr
	CVHLl9FXpJaZpVuJX85jdDn9xB8qn11FF+ArDao84zLxapL8LDjBb6sqxOVXTzK/aMMR1lNqDIR
	peAV9WtyV+TuwEK+qOMulBlLQQuBejKRIM3aWiyk943w1CdQHC336vPrc0Z3r0RR4TzfSyRvARF
	EVhqXyK4YuRPojPQoaTKK2CIPXTAoLzY8nlE/f2cuz3xBX/2D2z0IH7UflEyZPg8/iUInrk6v1L
	DYzgy6fVzCTPpwVuopURoG7Kc8PReS7ZKHXofp30x9WYSb0yolHiq0MO+kWt9UhZaXvut+9sGFR
	J3LaIv7PjQTnGDCsBZrbfY6WhD7tIKKrmV6Ksbiu4W/IBih6VXIayleW1Xn2cgYGy0nDbOT96Mj
	AsENNvlFIZeHAW1otih33wW7VmLRF691zzjlfwVnyzqvjXhnBYZGfAY/ZxIb
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr13181084eec.26.1798125108090;
        Thu, 24 Dec 2026 07:11:48 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm52429379eec.18.2026.12.24.07.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:47 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 12:11:37 -0300
Subject: [PATCH 1/2] arm64: dts: qcom: sdm630: Add interconnects to the
 MDSS node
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
Message-Id: <20261224-sdm630-mdp-opp-bandwidth-v1-1-1784b7bd0b46@gmail.com>
References: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
In-Reply-To: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Dang Huynh <dang.huynh@mainlining.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798125099; l=952;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=nra+eTvONQnmmt/MqrxbwjY3+7gV3gm97K93NlmWJrw=;
 b=XsbJfLbu9ZR3yW2FAgbeAzjo/PkREgoCv1N2zpiDSqtCyDzaXXXtmWf/9wnpJGuLG0Dnd7gSH
 6mvV7dWmHEbCJFtEAa5rpouqng5J933YZQ8OlKWlIGtLDgGYt8GLhNL
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The display subsystem reads frame data from memory through the
multimedia NoC, and the CPU reaches its registers through another path
on the same NoC. The MDSS node describes neither.

Add both paths.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..517462eb7489 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -1596,6 +1596,11 @@ mdss: display-subsystem@c900000 {
 				      "vsync",
 				      "core";
 
+			interconnects = <&mnoc MASTER_MDP_P0 &bimc SLAVE_EBI>,
+					<&gnoc MASTER_APSS_PROC &mnoc SLAVE_DISPLAY_CFG>;
+			interconnect-names = "mdp0-mem",
+					     "cpu-cfg";
+
 			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH>;
 
 			interrupt-controller;

-- 
2.56.1

