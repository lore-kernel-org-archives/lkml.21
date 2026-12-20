Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777596;
	b=IgjoOmL2WCTNXuaVFTmaRooc/My/AfLjILfajC2vLco18nsKcI+XMJ0PlR+JG4hRBDjY
	 t3JiCz8f8dhi/NIetthp4Z/VM8Ng58qfTx8cv6h0TpyuiRMx+wy8mZsuFq/23CcJb6tkQ
	 4uP3LgdARkg5EZSTBJsns7WfmqWGEfjpsnuuq8/4Y7uUGyID4LaxXXBJbbCfT54N4DpqE
	 +WUiK/f68dITDjGjpLVWDOk69R+AIoBFf3oXl1wVxZLmUFRJOUjSiy8rzBlwCIk7hA7pt
	 81CWb0++C5b2uUzawmyUEeqIu/MkJW/BVZDPN55D3PnuETe+TXxh4dWBLIz8gTyn8QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZqpKFRajPk09/jOZfbmydyxd4jtVhA0Lha978jo6q0c=;
	b=0J/Ahn2qqV+UTsDC7k1XVRL1+Bsd+jXp/iokhR9ZgfM7eiHPjHx3tL9twO0aGrKm2HhY
	 rVJiSnL9ENwofo0GSXD4TtVAN5PebO4puz7wg7kcVCu6oku4xCJIDGRVAEklZIh3t75lW
	 m93Aljn+H+d9Y8/x+g5dZwphiednSPSVY8geZFRvMx00BArp8xEdWxY/2gvMCp/pU1br3
	 NWuehpVoyMFYEwyD/Zkc6IVxGOs2NG2h/GJwBb7+B3BstxkKBOTPNJW6rTalT8rONe4Jl
	 jD0kq7EVGruqIwE3VuOvH9NgQik6CciRjcadn8Lb199wbnZvhdsUxllk2QZ9h1EtzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5PRhQfE;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD00606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD00606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5PRhQfE
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f1c79c8644so1494601e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777595; x=1798382395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZqpKFRajPk09/jOZfbmydyxd4jtVhA0Lha978jo6q0c=;
        b=E5PRhQfEWW6ICLSce2sFbtQiTM4F7VXUBAxzWWbUIaYMs2IPneYMffDHZ2YN4UqqHW
         9g+oLtWeDI5A/ApRM7oMdO4az/teT+tGu6VPYanX9RncPTX0dUVQ0TRp5WQXcHr99xu7
         emTfPonWYvjarT7f22ciZe4uBy5ivQbisabxqpEpZTg56X0RErcn5GGWFQ7cNXPVd0io
         e1YyK/qPz7lJ2qzM0v1u4DRvLwrW5VS2ejvNtlz1VrsL5Fjk0ge+y6u8tXnNGfcyjqxt
         RCdAPjPfj47fB4ovvJ6S3n931I3gaiyhrYoCgLDOF20BGh23gTTUaxR/XTnXCeYaeiii
         3Rvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777595; x=1798382395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZqpKFRajPk09/jOZfbmydyxd4jtVhA0Lha978jo6q0c=;
        b=EVyAUYV1vgziwXu/D8yYJgxi9r+bhop1TU3n5BAgzAxqQ1mlYs7aUPY8sIvAY4mQpb
         QXsgGkFJRBVwTjmzNP6YU/RUNXZS6CXObMJ/eroJEboJ6ngKH0PqFvtAYKxX8IhLIrhf
         TG1M9inc7zmkcsSumxIwjzJBtGn3UcmAish8bwhZl5G4peadS8aQbwnKm/+BTSTsdbUq
         K9WU+0q4v3vqWvUiWn5kjTxIjKQjyedXkpJ4k8kVwAlJIpI+AOafo9gD2DPM22G3BGoD
         p86uQLXdjc2sO35XlshCYraRGY3yM9XaUOatvsKFlH4jK49IWuP2OikSJ8hev5eeGQvE
         YdAw==
X-Forwarded-Encrypted: i=1; AL+hErH0V04xfmBenarXuosEahxA7ylaQ+ynfzyP3c/U2KbTy8+lS7+1iHV/ZgIhxFQNoLlKELI+OEU74RVR5ZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5w0RFI8S+MdquGgVosMUNOqc69hBHB0SL/o+B+kpacq47DnE/
	OqIWWqQP+PcpHxjSWXwRoHS9nMtb0MrMpz8viY3rSHHwALPiwb0ZKsjwgF98tODk4+I=
X-Gm-Gg: AZFdTZcTvq1ii9ZaMUOWEgXlZUPY5LEcuYj1ABKNJCm640Fe4rFSow58FggLHWFEiU4
	8DLvlT2kkd7FFhbt/lmlsz9j4p6p7A4Wqc2XDcQkjzXeU+U0/NUUNrISbZ6xCEdd3mJbmjqqJNU
	YXYYIORYpD5mHmRKLz19ZxwnGJqfQ6aC0681p9owxtXXafywZkwHWqbWb+Qal3kPv1LrjEzT2iW
	rTy7qYa8bRULu3azMh1ThRFth6GG3phTB/Rgc9gaBLzU3LPERCig58R585GN1+F8LBnPFizSARN
	kCXvYKBUR61iwct1YdX+qYugF7cLdy2uiJAprjoyTn+nIWXTtZIL4fw8eVnOIiBk9GPVVE/7RPK
	eSv8iJQWL8t+L0KRLxoHtUsB85jtYllTvuy8FdOdBIu5EX7Mk9vWvZASXs7/tKopHbiYmhKKOVe
	yTU9/SE2TUcZhoJTlfVG/tUg3tToqkYj/RechBvUDBCvrmBZx5I8bIxYFOPTlaXdFK5SFpZfzYp
	zRfilOOJPq0NRmnS5QCfNXw4YL52XYhF6oeyVKvxvlM9/HrbVKOgspL5arbiYZM89HDzZk8GA5F
	c89a+hmtvxQKBQE6wShIozxTE5/7NaCb2BNyIqdnY6DQ7JxOHt7DknR4pUSAHkwVLqEtkM1dVWn
	os2DqrWmKgzXNg7DqsCgZqrJJGzigB/MovA4olnygL2m9Ecg/bBvK9ynkN4w/Q+IkqqKvtCZitc
	bIoHeOWJigblLGUM5+RVJyunB1FL2gSP+QusbJSOJZGkI=
X-Received: by 2002:a05:6122:d0f:b0:5f0:5036:2fe3 with SMTP id 71dfb90a1353d-5f1d886d813mr1686858e0c.1.1797777594742;
        Sun, 20 Dec 2026 06:39:54 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:54 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 3/6] ARM: imx: anatop: bail out if of_iomap() fails
Date: Sun, 20 Dec 2026 14:39:23 +0000
Message-ID: <20261220143926.15706-4-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

In imx_init_revision_from_anatop(), if either of_iomap() call for
anatop_base or src_base fails and returns NULL, WARN_ON() only logs a
warning and execution continues directly into readl_relaxed(), causing
a NULL pointer dereference.

Release the device node reference and return early if anatop_base fails
to map, and skip reading SRC_SBMR2 if src_base fails to map.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/anatop.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/arch/arm/mach-imx/anatop.c b/arch/arm/mach-imx/anatop.c
index 7bb47eb3f..dc162f7e6 100644
--- a/arch/arm/mach-imx/anatop.c
+++ b/arch/arm/mach-imx/anatop.c
@@ -102,7 +102,10 @@ void __init imx_init_revision_from_anatop(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx6q-anatop");
 	anatop_base = of_iomap(np, 0);
-	WARN_ON(!anatop_base);
+	if (WARN_ON(!anatop_base)) {
+		of_node_put(np);
+		return;
+	}
 	if (of_device_is_compatible(np, "fsl,imx6sl-anatop"))
 		offset = ANADIG_DIGPROG_IMX6SL;
 	if (of_device_is_compatible(np, "fsl,imx7d-anatop"))
@@ -138,14 +141,15 @@ void __init imx_init_revision_from_anatop(void)
 						     "fsl,imx6ul-src");
 			src_base = of_iomap(src_np, 0);
 			of_node_put(src_np);
-			WARN_ON(!src_base);
-			sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
-			iounmap(src_base);
-
-			/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
-			if (sbmr2 & (1 << 6)) {
-				digprog &= ~(0xff << 16);
-				digprog |= (MXC_CPU_IMX6ULZ << 16);
+			if (!WARN_ON(!src_base)) {
+				sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
+				iounmap(src_base);
+
+				/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
+				if (sbmr2 & (1 << 6)) {
+					digprog &= ~(0xff << 16);
+					digprog |= (MXC_CPU_IMX6ULZ << 16);
+				}
 			}
 		}
 	}
-- 
2.43.0

