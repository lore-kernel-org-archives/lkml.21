Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326388;
	b=eLcY08dcRHvJxQVdJI+4InsN+5bjR5Z3caBQP2zXGVdjuBQ8/AwI5KAXH8Gu+qB2H/pP
	 usaVANgjWTj9NC7PFG+SZEf/+2TMmC0ovsCBijMoqkjKZfHfwZ0U9SfyHQ1UXIrq3Vm0g
	 N9/UOU0AH+HuWJeVcoE5A6gerwbAchySBg9YWblTu49ntBput9wYvNsGvCdZzETUvH9jz
	 I5EVy2v72l9BWAIytYUm2yRve2qUBx2CNvIKcYbxEJWbMNq+Natp+QqMoMZ0UZ+lTM2g7
	 Y2HQtQj8ugMlPy6ZmfrFaAMnBQlk+Sm8uu7Z6uIlOR+2CdCoULM1wJ4oTPMz0XMaVCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
	b=xXLf880B+6Fz7fm36fVTrWlYqwS0sR9cDCyPVt2FUXYUGfi1xHg3PmJyFTAFPc/K5C1O
	 Y+loXVu71JdNAgLvGRolkM7d1ZvxruydwN7pfAhTaMvrSlGXG53sjRyVGWSISLcMmZ/Fa
	 Pl7/Rwr5ELdwxAOZcUErKZMBmvqLUz+JH955vJfFC4CEF1PRywx9MCr6+3ZH5Tg5j2/PP
	 CiXy01/P8GQuHC4n/wrYNuSkgx0Sv6PYrjAleOK6jdJW82O+GbbbBDLWu8MT1HD+l/sVj
	 FdEKz6HNnv84SNSozAz3rRHTj3kvEKWVaYqWGxpMsRxWBvGEVlbO1kzuC5hgB5l1c9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPRoG7nB;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD95606A327
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD95606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPRoG7nB
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5619072c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326388; x=1798931188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
        b=SPRoG7nBocqJ9cSEXOwdqcVuWwYtW+Z+h8UdrNAYw1kWZjQevfzHDZfZzSW2R5l+BM
         gxJ+197Tj/pkTH+cWznZ+SB70mSy7OfX5eA1gn/4exvQtRJbHRadn3g7x+5zzU2a8jLf
         m6DqMduBLXpOpeswBQ7HHLkIE0Es6wFTyWEukqCqwbX08VzrpyWZoZRr9saaStCberHJ
         Z0eCzKq5aR6g0sROBAtZ715jqK49JhTY+b0dIyBngkr5tmt5z/wBoWD5pvWWVdIhSnTr
         ZPhmkB2rALr9VOtcgibWfVSsG80jmzitME4Pdx/wWdOFimWfYErgFJxr4Y9hSqjehVGC
         1RwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326388; x=1798931188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
        b=AvotIlwnK622POwS5f3YnlY3CUPfFDqHn2mXy45m/zn9VVh2vkW+rSFZ8p9cRh8kH8
         1v7D5St2T7gyZv2nDV7Nnuty7O3gKAsNANo1XX6T/WGcteYDmtt1cqGBFnsKyY3ZK+pv
         EZAMrORzohlT9vjfyG3B7d1lXLz7XGOwX1YAwnZ6Ieby/SeUXGqriYNT4L3gEPxhZRtV
         a3tPqSFtmfrl6zHIiZ4mqC20Oye2iAnNQwiCr0z/yK1damr19iEJdvQKB/3Y3C+SMavZ
         FYGulVkN+R1wSY8dE+KDAGhUWgaZB+gExJpQfHuTkCpQpceX5z8h7d4bDDPbIKH0u0Yu
         mOkA==
X-Forwarded-Encrypted: i=1; AL+hErEXlhl0vL+1Ce0hCVe4/snsCWCR3vKck6eZzWl5foK/g9AjkrWUxd9bWXjIvsXZZgBfkel72P6gvXo54NE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF59nReG9Lb3YrmitTu2Sl76eTQd0THHIRKWpPjIW9rrHuWMGCy
	bqz0GUL8uyWbsLuDUb4WH346sHITsr6ofsta3Wk3ghfL6N22k6etYo5g
X-Gm-Gg: AZFdTZcm7qkJpf8b7543swxngKaqR4FVdku/N1TWbyp6et77G6X7a4091/a/PvUs2yA
	FT6z2hUZ+deE4fCwljHi1JBKV8c0q5/z3m+evsW3QUeMJumefr/7SvvNh4QEv15hNvrfKdxI55+
	NQ7wqVZ+peLpmSjCbDCTfFyz8N9+1d8RS0qDkqONfW/PQEj3RHY5BfSklPwxvMuT3eok6pyNh6t
	tm3JFYrtn0QybhXejO/7I1M7djaTGYCcD2sGSr65OlfXqq4JxIxeXs9MW+imRe7AuaS+iDCyve6
	Qt8NGpXihW3pALgoB1x1D/hbX1IkxI0Aehy4p8TwP91QUb1mAJepDm6nzcQZ0Wb4IJpLvk7Hv/l
	LLnMuDTUhOlf0Q92XIEaVe/K8kW8qVM2FTlYUMOKsisgTXdRqWheyY2+YV4UiZPJEGqRx+k4Ema
	HnamJwdhMB5nRxeP0qVbCwByuExBkmon8iolxwQfmxsCixnwnXr7KxnfFwltq+v/qF5l0wqDj+t
	nS9aAah4eL6v8dEJ5F/QEzt3Awf1ifVbcCyU61mZxaSp0KPSrNEoBSi23TtT+vaBvccCPQAR5tz
	4MvDE3SML6BO+viwNb39KOpq3OvZVNXFsA3GdWrjlN/z5wrnOuzz2kLPo/BmhlFx8E9kdrtYXJO
	9qKa3QovbagEYcvC8d4csWlfcuAiL0oUjcCYYyQ==
X-Received: by 2002:a05:701a:cc58:10b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1c9b8f0d488mr14039193c88.18.1798326387659;
        Sat, 26 Dec 2026 15:06:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
Date: Sat, 26 Dec 2026 15:06:18 -0800
Message-ID: <20261226230621.1562985-2-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

On ThinkPad T490 (LEN205b, TM3471-010) over RMI4/SMBus, short taps are
missed because rmi_f01_config() writes 0 to the doze holdoff register.
When platform data does not override doze_holdoff, rmi_f01_probe() reads
the register, which returns 0, and rmi_f01_config() later writes 0 back
to the hardware, overwriting firmware-internal holdoff state.

Skip writing the doze holdoff register in rmi_f01_config() when the
configured value is 0.

Fixes: 2b6a321da9a2 ("Input: synaptics-rmi4 - add support for Synaptics RMI4 devices")
Reported-by: Naor Livne <naorlivne@gmail.com>
Closes: https://lore.kernel.org/r/CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com
Tested-by: Naor Livne <naorlivne@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 7d7ed463f74e..8871f85437c4 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -615,7 +615,8 @@ static int rmi_f01_config(struct rmi_function *fn)
 		}
 	}
 
-	if (f01->properties.has_adjustable_doze_holdoff) {
+	if (f01->properties.has_adjustable_doze_holdoff &&
+	    f01->device_control.doze_holdoff) {
 		error = rmi_write(fn->rmi_dev, f01->doze_holdoff_addr,
 				  f01->device_control.doze_holdoff);
 		if (error) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

