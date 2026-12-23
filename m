Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018312;
	b=u/gUVgnS/17WnWqlUdbs7SaVvGELilL+QoMNpeaSaVJhPucOmLqwoF1PzHToKI68P1TA
	 I+3zGOq4maOA4lEO+N6Qd6VH8rvFPtTcuNfY4A3cKPCTLfRuWvuSVV+lmY3k+vrRiorz1
	 p3a8zxDgFVVpAJFfYurtHYkLZP1g2kv7v0mNoRT8jjWwawhHwAH0ijgkOP1/0Gv4FhvkB
	 UEr6iF5mdFkVm1xR3ppw1JNvwSPxxDQYIOUNqQeSXnJzK/Y4x/lVGgYaC1BUcbDtIaKNe
	 p4WI6iULAczIb21z2zkeVBKjFbmFamZ1KRgN0gozg0u+LC+hbpOOTbbe3mYwcF5Y+cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Encoding:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
	b=DalmH3CnngKXKpDpfkkAQP03GLZj/Ns9simqBM04UIToXJ4THXsQl+T21AslwleCpH7r
	 tM3u7plBh46M90Fbfga/sCNbOPAklD3aPQ/PtEYCVPfX1XyhfZrNq9avA1W7SOIHvSq3a
	 nNyGa5q6PfUd9mbzEiKym8rMsfmhrLHUquiRS5/HxRox9r8vF4Kro/VjzIvraxBBzV89/
	 kFhmoWXNpZ9dsB3IOfVKDoW39M/1/z8tEBGg3yuN68FS2jiUSa4r9EUaa0c0bVgS31JD5
	 pGaJzGw0ISHJUv3PL++mUQjeqeyG1rIP+4d1rpE/JTRRtqoWsL1fjrreYHYm0LpFi6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSOWY2gQ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58DD606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSOWY2gQ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso15944265e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018310; x=1798623110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
        b=iSOWY2gQFB7jxs630Y5qydRSW8rljXAz+m8bVYJPZXXixzm6hYKBFIXonumFdeh36u
         eejs/VhMuPtKd0p9HmreWy4awvRQUgecHMmRttXkwKQA6BZyGW/ERgoZWoRDrunXqDqN
         VRGXxqSqDboddcohzZuc2mRFVqIpo8kwa1OTQGgm5kmgXH/xJgF/aCi/RHHj959E7wBG
         wive01R6Ddt46igR2D6gORyHSrcokXcRkmWSCpZAhdOEZHMB+VUPBCc+IhPISzrT9t+F
         0oee7bB/bkE2n8bP55N8uXz4YaBj5aY3ChIY10yptPDkEolkFOA+v2HywUPTmCARjSsU
         VWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018310; x=1798623110;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
        b=PFdhH9owFTk+ak7qX5t0KLaHr87hFSNq9hzRXsLgwUgTcpTXI+3xk/tL5hJMcZQXrU
         iBTONOEdVau4UOA/tnWKOOYfc65zSf8OZ3ckyT7Q/7o8ZTKDIUcD5aNa8G587wZSAWd/
         vsTCRcbCyJi1fMqrou0sdQZ8x0aZvPHPK3FuJAXwxvLoyUc4eaHHpLdEh4q9o8zjiwPp
         xBqrTnKc7041K4YDSDzCw8ajl0/fs/VAwvTrGA02g2ogxiuko4WjP8OnVvx4ya6AO4Zg
         rxamuS/j/iyUpnLH6Sy0GTonZ96llcCaQD4YVLn3q/BqLorvRR8ywul8wbWqSdeMDjUm
         pMgQ==
X-Forwarded-Encrypted: i=1; AL+hErHz95p8zU06aU03MV7+13zbEbQcFHIGxzIKMWpnoib2zeO3+8mNBmNP/NttND78A8wnFaIvYeCW7fu0sEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKkoxu4kdy+B+8QBqAjr7veif/5Cs6WI3iNr/A5saJdo9MdTv+
	GRu/YIVQC3vwSICsHNrFKMP9aYupD5zbm+Teq8KVZ+xoXjnvlG9W+vms
X-Gm-Gg: AZFdTZeY5XKJ4fzLtcVYxxpJVPC96+xU5KIypwC7m714pRzYg8saAbgaTn6rnmbDR+N
	jWMJpeKUD9/wM+Y7T0LxXCNSN5SkW7kD1eDrpW6lhoTVXafEc1ltrSnvM4RE4nHfPZUPf7W87dn
	Bf4wwr7VeyiI9x9kKRH8fZ1e0yIse+vso059fmtiaddDl6FpAocGfYs8GvykpKUvkZ99x9WWlS7
	b1V4nRAtImYtBgshiVEJpKoe54wOSb2l6529bqCFThyHxkin3KHZQuijcrtU6/T9fdbxb3bU/6o
	JKwYbMN2hdO9XJ37mWzm2Pavk73shyx47XLqXnVjOWxQRepkWoKUc9sxD35KnBDhWW2yZijumhi
	nORk1m2gvOcfQWyMcatiPbpNGKuow7RLzg+3xW5mO+xHpRJl3xYW79jYKDHnvDk09O5C+DqxFM1
	jx7KFX5jjGSys9Y5vWnq40G4apOL7mUEKyMF1SdqM/mjj9aCGN5mcaUZ+9aPAEYVk5zMJsG1IUV
	UMNlo7E3FixcEbh0yNIJaop/KGtIVoXszQBaYvv9VHuKwUPejCvgZu2L1ttWVXrdxEHbpNo8nMa
	jsNzkN36CHeNX+xO5rt671kdGGTtJBQETRxapBuNg35M2N9qVvsHI8lrjJ2BRWPX3Ts1gdgpoko
	M8CihA+EOtlQeSScZ+sWRYGDL1eW6Bm6f+Keda5CCm0WSFlB3WkA03RBM87pezGfHdkaNxKwQvv
	xZc7K4Gjr422PF5RJOkL/FQSBiKgckzoP51ke7dWA3fXOF5dWuZDv0wo5qf4a5/PyMVAhHb/QQu
	vCCQNo16wDXLYBDXEA=
X-Received: by 2002:a05:600c:34c3:b0:4bd:a4e3:a6bb with SMTP id 5b1f17b1804b1-4bdcf8be5cemr88322505e9.10.1798018309940;
        Wed, 23 Dec 2026 01:31:49 -0800 (PST)
Received: from ?IPV6:2a0c:5a82:c806:b800:c90e:9aeb:21de:585b? ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm349330115e9.5.2026.12.23.01.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:31:49 -0800 (PST)
X-Encoding: 8bit
Message-ID: <179801817593.382350.17491054554636592651@gmail.com>
Date: Wed, 23 Dec 2026 10:29:35 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] Add OPLUS OTG VBUS quirk support
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on linux-next next-20261221.

Changes in v5:
 - Address the sashiko-bot review of v4:
   - Handle NOTIF_OTG_ENABLE/DISABLE only on the OPLUS-compatible quirk;
     other firmware keeps the unknown-notification log.
   - Serialize the OPLUS setup: enable_worker holds battmgr->lock across
     the notification request, USB_OTG_AP_ENABLE and the initial VBUS
     replay, and otg_worker waits for a setup-done flag.
   - In otg_worker, recheck service_up and read otg_enable under
     battmgr->lock. Bail out of setup if requesting notifications or
     enabling the AP fails.
   - Track a pending-notification flag, clear cached OTG state when the
     service goes down, and replay VBUS only after an actual notification
     from the current service session.
   - Disable OTG VBUS and AP enable in release_client().

Changes in v4:
 - Resend the unmodified series via SMTP: the v3 patches arrived with
   their long lines hard-wrapped and did not apply. No code changes
   from v3.

Changes in v3:
 - Resend the whole series after v2 patch 1/2 arrived with its
   "diff --git" line wrapped and patch 2/2 never reached the list.
   No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - Patch 2/2 applies (0001+0002) and compiles against next-20261221
   (qcom_battmgr.o, clang 23.1.5); checkpatch reports 0 errors and
   0 warnings for both patches.
 - The quirk itself was previously validated on a OnePlus 11 (SM8550,
   salami) running mainline 7.3.0-rc5: with an OTG adapter and a USB mass
   storage device attached, the port switched to host mode and xHCI
   enumerated 058f:6387 (usb-storage, sdg); unplugging it returned the
   gadget side.
 - The locking, state tracking and teardown changes added in v5 have not
   been tested on hardware; only compile and checkpatch were run on them.

This series was prepared with the help of an AI coding assistant; the
submitter reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |   1 +
 drivers/power/supply/qcom_battmgr.c           | 120 +++++++++++++++++-
 2 files changed, 117 insertions(+), 4 deletions(-)

-- 
2.56.1


