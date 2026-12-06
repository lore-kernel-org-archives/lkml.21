Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563316;
	b=Hk173dea5RqOFvED4l0knF1TT+AMWclcieqQpBPo+wucOOwsnrr7SOE5KFFBLYNtyHVq
	 jIa21meXWGvTlL3JIOHrsGdL7QkCQV54pC/etDsZANF3wUAlzzN4adc4bFqhQP03qgBoo
	 PKjHrTShVO2JheA5EayPK4SH+EDRo7R5gabUlGlLAIOS8qVswlvQttIiMzkW2VtORgos2
	 KnClIfMTZM2DJEN2BSTuHpGVfhq1iInb8GAoF/A3HiVYnoUWS6QZ58Ilj2JqDZM+5zEma
	 DAaJoCO8b5h+4QC7QFBAkVyvV6UvIFAhTYPiPZA+JtKUweYAwG1WTx0eLINHHbPLrzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=HzTHHQus/Gih5oAJXc0WBchxXy7IQvxt22Tuzx8tkrc=;
	b=R0g50K626eDIB1ns4THqGZ7xgOZnNM/soGGffcU0o3y0wfXmySj827RdlKEVpz4uIGoH
	 sYr6fgI3LQ+WDFKSW5a7lrcWp2SIGxVf6ZuOilXRDaqHIddaZdwvmBRDzKivX7OQLe7UB
	 osl0Szb67Cw6tAQAJUIUGzzQqQ8ci7cedTCz3ArAlBWRsIQY61+zd9YgP8g8M91cJXMCB
	 T6cgGnQ89jb3i8wT23D6LcuA4Hj2+WEWoB91pJ5/hFadkI0O0f+CHFrA17PrG63BDsMab
	 TCtyt0Ov7B/hYUAyi+c/vDep4DtO3VONLLd1nWbHTQoyg2M94JDcY+IlFNY4KgLtjoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sg/BWzpb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53F1606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53F1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sg/BWzpb
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9905d61449cso532752241.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:21:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563314; cv=none;
        d=google.com; s=arc-20260327;
        b=pGiwSgCyMB8s2206xgqAkSde9QOAs/mUBpdt4eCPXi/yKKhLwgO/7cio8wcI6llnto
         BbKiEdmOuH9/M6KhIV1qTv6W++V+lsaV7yQMwj7P/KQnU0D01+bZuml4d7Q58L2GdR2Q
         DlNY0U2orZPBq99Y+MXMj4fO+571DNTimesQJj6VC3KOsCNDiYCoiYhcXaCR92H+eo6t
         NlkWLd0UtaRFztPeVHAhoqgxfyCBCtixZKzpaQA4xLejduv/wbuD7TpQo84rqDHJrFPi
         KYulmyWOZlH1/iaqrqE2aiuzchC90xKsoLMFi5tcZHUQPle13K+2dB8Nb7G9D58c1VCh
         2s+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=HzTHHQus/Gih5oAJXc0WBchxXy7IQvxt22Tuzx8tkrc=;
        fh=uhnq2eco1VLSWXTgLm5iEDkEeJNVoj4R5DKTNw2ZDiI=;
        b=l35x0rhWjYY68wAEg2FKZEfv5rMTZmcot045Zesgd6BtJXmigULQJtli3M2f3h1Ar7
         o2XvVs/oW6AfTMj0Ly2/S+X5f4zmGDnJivMcbJblO4vTStrrtRjrPi/jM65+dIb9hLEn
         5Jop/rLbyqrT3gZ4yJodK5d9LKose45l1om84abT3vCHk/yNW/98MSKcNsHBH8mn2eDN
         02k2RIIDEmfxyNjs78oit/maqchzvaDQpyzwnZ7fy/kq3P9wK2hW9ZTiVF7OupeWmIRV
         NOXArLL8jYELOjw7T/AkbTncRp/N7CjviRy5YJZYJHtkQV1JYrllU2I209mLXwgNMoiZ
         bKIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563314; x=1797168114; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzTHHQus/Gih5oAJXc0WBchxXy7IQvxt22Tuzx8tkrc=;
        b=Sg/BWzpbQmpwMkRgfNF5AsM/XXqhvJ6/DXamOgZwhUK/3DKfdM5P0HD9OX9sHHWMdn
         8oouA3+MeJ8/0z4gBPFOkt2wBsv1h57RwdGt9SAzjuo23aco5WQDRtiGpVhbxxwXSnLy
         4ego1+SMx9dCBfMHf8DaDkevhAGc9Wz3Dn6JNrtdG/hhNH7sFiZ5xvfGIS/4omK2/9Sa
         us2D/qxY+cal7erKqorZtgCuhzXeALVkJDuaonzYxmu4f2cPwjfVrRdkJ04aT0jAoN/b
         F09RFVGlK8i57RwU2K5IX88ZXi007oN+17OOJLkAbTqRZWslDHgUKDxPFYlegVcbzAEV
         PJqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563314; x=1797168114;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzTHHQus/Gih5oAJXc0WBchxXy7IQvxt22Tuzx8tkrc=;
        b=UmuOJGLyABUyaW7M18ecOAb5sXiiKOPOEwFVqyHSDeAqzMlUke3/oKPh3iLiTYsXva
         3loVI09y3dM8uwjMqPZjcNPCW3e8w9U7fy+Sg+FnogAtpKUhhkYLODYmMRtLg3T2Mak7
         uatticePGnrAKwoqaZzxoTcf3bVNUCdffYlcIpzeA73UbqhpMUtZiOEMKTVmw/HyJu3J
         bFBE12gXFrF7kSwjEUj5/Gm/kGfhGEmwsdpg9owHFcR1O/qXPztvtTtX79Jtt+Ept/Kr
         9vHCRAK7PUl2abY6gsbv1cpl8xkC1ZSwJtZCXrhWIDxoOLs/zMYcQX/yti3x7qVf+xnJ
         htUQ==
X-Gm-Message-State: AB4q+uH+HsahWgrAdLBmR0DmkqBMmllU9lgxUcyF4oRBaqBKkhah1S7j
	nujJSOWZ5Tay4sgp4ORpbI9DSMt8fIIoDKjS3s//6OINNHwtqN5KpSqQrkWndiw/Snc3PVfZpVA
	RKAJJ0BOsyNQpO6rPZWmtD5kGLLQxksrq/BS+jxI=
X-Gm-Gg: AZFdTZeltX+BjRUpYwY7sqXrsa/NudLLrNmQCe3KYAmoZyNRaVAzOtU2DHG/GSPNsMV
	/Qn8wAZoUlDscwI5yw+MMrSOePRcjtnZVd39IjLntz5TzBWXzMKGS3PS18fL6wBVCNqv5eK9+rd
	t0ED2lfK3yoQll2lNkxcPDFsuWLuETmjxPAtQPTsPjiyE77UAv+PGttL8KGYk6ZL125FKYT2jER
	QI4WIV/s4MKckSrd/oPOXpyDVnGzE5niMveYq2OSwOXi4J23nomSXBmswMDG94EUZAZitukEfeg
	s05MuqILdPdXUSZVxAxEvDMg7HdmsmtH96R3hblI35Ia83oGSsEOs4CBCqA92iyZebAKHyqybQT
	8+vIih81howEScpO6adgr124FzfRWX/uK+0bEdQ==
X-Received: by 2002:a05:6122:3a0b:b0:5ea:d32a:16de with SMTP id
 71dfb90a1353d-5f01d0d6d8fmr7024686e0c.15.1796563314561; Sun, 06 Dec 2026
 05:21:54 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:21:54 -0800
From: Anggara Putra <anggaraputra87.ap@gmail.com>
In-Reply-To: <CALo22m3=RDXwU15tdmBTjj5wnZKwC5SgffJ_VnDH0DT6zebkpQ@mail.gmail.com>
References: <CALo22m3=RDXwU15tdmBTjj5wnZKwC5SgffJ_VnDH0DT6zebkpQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 05:21:54 -0800
X-Gm-Features: Aa3M54oEMe48mm71uF7ai33zSGmaG1ngEb9EzkrSSLlJPKrHgJt9K6lllfmyw68
Message-ID: <CALo22m3sjUA+eqe5M9u=ZV6M5WeTJtjvTfa_dhy+rPpR45i4Ow@mail.gmail.com>
Subject: [PATCH RESEND] soc: ti: Allow room for the external wakeup name terminator
To: linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pm33xx prints the RTC wakeup source with %s. The ten characters
in "Ext wakeup" fill the src array, leaving no room for the
terminating NUL. Reserve one more byte in src.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Fixes: 5a99ae0092fe ("soc: ti: pm33xx: AM437X: Add rtc_only with ddr in
self-refresh support")
Link: https://github.com/KSPP/linux/issues/380
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
The TI pm33xx and wkup_m3_ipc objects built for ARM. In the
rebuilt pm33xx object, rtc_ext_wakeup.src contains "Ext wakeup"
and its terminating NUL within the 11-byte field.
The RTC wakeup path was not exercised on TI hardware.

 include/linux/wkup_m3_ipc.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/wkup_m3_ipc.h b/include/linux/wkup_m3_ipc.h
index 5e1b26f..087d6b0 100644
--- a/include/linux/wkup_m3_ipc.h
+++ b/include/linux/wkup_m3_ipc.h
@@ -44,7 +44,7 @@ struct wkup_m3_ipc {

 struct wkup_m3_wakeup_src {
 	int irq_nr;
-	char src[10];
+	char src[11];
 };

 struct wkup_m3_scale_data_header {
