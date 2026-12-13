Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165977;
	b=GUww3tdtQ4fRXqzq78XzqhR4h4FB4aLZWC0a7yGWRZ7/ymUTsPAitotEBVn5Pj9VZvvV
	 EjA7omba3Y0rZtjYDEf+NQNPHO/7B1Q64OOJUeJ3QnHZdcg4l/516NXyheDRMhb02A6Uv
	 MDrYzyFvhcYQqndFHpEfuhs5V3feBG0DDqmyneZv0wAy/QS9wct8631Z3091Sx+zKJcYS
	 DYHbbvcIBmkc31DFJClGGMIbz5vpkL6pkHJGuiGAxTGCQEXZ9mV4fk41SBeH36i/37kAN
	 7S6fgAl/cUAdijChzfoA26LSKZUTzMVWKRWMshuWUX17UjesqC5c6uwv5/aiBldcsuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
	b=bXVR5opmyL5oc9brKBtI5/+bpO92xaOHE/EXuVFwh8MaXfqIZxlYoSYZLZ8kfYaxUvhp
	 eFOd88m5HMXgX7cYnW0Wn6XgJW5ENre4INMxGhQAmqkT90PaPLcfk4gZUoWeh7LBAIKZ9
	 BaEt1dpY0ymvX4PmmGqYfLntV+TKUghgg/B2huO6TE5AKTknvkb/4l5WffupFmmUQn6CX
	 quzWafWP7lOQPNsIXjPm79/v4lGZuUqQ3chDR63u32Kl2tKrev3exvOnMK8raYGHzMh/4
	 I5dY5L7yIq061svg933zQjl0poYSn9kOkfn+8OCaCIz+WYEPFx+OM2yQtfI7r5Xe0hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHDfZWAA;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DA6606A338
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DA6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHDfZWAA
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so6182900eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165976; x=1797770776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
        b=uHDfZWAAxN4EFmhAFN1gTioLyudEkaqKKanOOal2PAmO38YoBwhYbXWKZnwdDRFcf+
         xClVkoxu1GR1Cv2zZpowZbLWnnSmsdmKKrPHXhoPlGFRPQFKkdRG/DydZXfWyy4EI5Su
         N8ot8kxLfYIPHnR7edHSid5bs8aBxuzhCQEh/ctgRFvO0L1zy9e+zlbGPW5LSC6kO+fH
         EDnyvoGL5h2kd2Y9FY0tXjGYC670PvpkkDfq2WAgoC2v1rEy00hn8nGr3ZvhMkjKKNnG
         +M7gProbGLDayj/yh22vzieKNs9obVUoC5ok9w0djGeWN/jPs7fxLG1WFUd1wrzL7aLK
         7qKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165976; x=1797770776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
        b=woPD4mzPa7/l8a6p7lnNxY7YfDlVgow2ODQGvckBk4RZXNNxSHrtJRgmH1hKB108HL
         x7hHnhbW+YNQcbLi/Gl3cYFtxQVIJruf02c2H1WykW8wQpYx0vl/KSubVjk71qszsNna
         ANyV2hv+Efq93zwU+OR26nwc/s9cMmvLr9EHetML4yv/Lh9SmWIFDNWz4ErXQhoOZmlw
         Do828UUfs+3V2rRZxq1h4hYioymXjiEjb/hcIhQnjo8UfmjKVbMpMj3yowbMxJDS95Py
         0soK/un0G5AqcZTxHvp9ze51XxlmPK6bCRbEj3QIcbNVxDSAecWOUxWVmmgpbHW0eMSa
         gJGg==
X-Forwarded-Encrypted: i=1; AL+hErH/9JCPwdRuWWe1dhxk8gV+4MeOJHQgm3vC/Jvk5vJNlVTSJ4Ljz2s1HW7ahb32E8HVLkNF3ce68YiiIMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB4kfctg2SmLDHxicmmDOm/wdZNpz8pj0u0t9nAtV0ZjnigKll
	9Kj2z1mRPw6fNsWf5QBH3hKQQMhA83cn297g4Ri/pVzhmMFVXgvX1Fxz
X-Gm-Gg: AZFdTZdX7HoMpnqfrVwYmk4bQtGSQwa7olBgn0IBHqzxIpjqw3+fSux4m90PlWATOfb
	AODIrqVn2ol/04fqApnRsXBmLtJfJoRtLUcup4SCmXI7SyLHlWiOCCx1FXSYZsJmuQ8u9h0MRov
	dogPVSoOrGIBwM8r4IGbenMOCRzB7DIFImR1sSixhxBVE83NYs3bYaQ7w5sFwK+z/HSWic0bZQ7
	xWl69iuHrMsQm3HRAlc3b9KZqCLp0UcU/qU6Y9ii73a08aYiVH6OvEU5bRGh06fF0PjeNpHel14
	HglPBSTkuoRNA/8AhmYIF5mCumRk+orWF1nuBRqP5nLhgWWFRMU3P2LC4dDhHE7EL+FIhzQW6Bn
	KqdYvTBTtIgiIJzT4rq/bVSquf7thCQk0bVeOj89Fyqn8Z9aQzPDepHuG36HuLJ3fCnm/bNkDeP
	iPHCLOi2o2xMW08M5DV+DCa9Llkc3kqsDLGLXhyJcOjQgex2SW6dgemAUADva4OP5odiL2TH7Ch
	ZJyOJPB23011mlFq2C0beDaTDBe9YxQJoHpUxWK5lcDqbeHnQMY7lA5Q0YULOmnDM/wI63TDaO/
	jK1DQKSxnm5eYGzW9f0QfCresGV5USe6RnwwQscUWCWdV94=
X-Received: by 2002:a05:7300:bc1a:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-389fc93c449mr3825090eec.18.1797165975813;
        Sun, 13 Dec 2026 04:46:15 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:15 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v11 1/2] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun, 13 Dec 2026 18:15:40 +0530
Message-ID: <20261213124542.127482-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
References: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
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

Add the compatible string for the ASRock Rack B650D4U BMC,
which is an AST2600-based server motherboard.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index b7e70868e..c2275d7f4 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -81,6 +81,7 @@ properties:
               - ampere,mtmitchell-bmc
               - aspeed,ast2600-evb
               - aspeed,ast2600-evb-a1
+              - asrock,b650d4u-bmc
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
-- 
2.47.3

