Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303333;
	b=zEreEveaLvmrZ6SU6/KyD7GCSZLsrv0D3DEmv7durzXdcf6gU4TX82D1yLZ/Eh+ODgup
	 wQU8eZoUmgP/RLwocZkkbrey7N+9i3aNjG/V7fBEJDP7UfZbqBSReo0qZBUlbVnFEpvwN
	 ic+8Nc3wzMnT43qEr1StIZ9SPbqJ5RKT4dJH02LFQJkyhZpk6Ioit6dRxwdEbAmh6C9RH
	 9BADc1iOMZJ3QU6mbvURk4Y8EMqJRjae1CMwnXDR3eKyBrTX+weBrykow0Uhe44AFHm92
	 wsuMYuNZuMJPBmC8QUofLrdAnvGo2Z+r1fqAJZ0aL2xWnLFTCrfTEd0jgHbq1dbHdSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5X3qZvlv75U+JiIWZcvBm+RGeMvKKJ/zXHGLGsiIPVI=;
	b=XGu4D2Xs4P7ZCg4xVobWN5Pgn8mbiZCvN0NAH/aTaKtx1MlZIk0D6xZZMS7qxkTf43qO
	 qItde0gjyfh34nz1HwnZlg3xN0IbZH7bK9i0DjpRGo59TZNXUT3iUeZuYu50CB9JmlQ2/
	 2XU/fBhHgtXJ17Y0xwf0rf7mZrcIkz32/MSeHstKtmtwrjglpM2RnoLBz6nXgZJ1W/vxx
	 9P1sjVka0QtU//z9D4qabSsqF24ce4Fbq0N0wHhUsDN32hllyU0ahw1kel/sLdMuGpkOc
	 GYrQRnNzNL5DxoIckCBH4woPQxYSuHv+Pb6BtpQadADDfTJCS9eHqtBPjLvXU1iSJGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ6XpUc1;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB40606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB40606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ6XpUc1
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so23045977c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796303333; x=1796908133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5X3qZvlv75U+JiIWZcvBm+RGeMvKKJ/zXHGLGsiIPVI=;
        b=MJ6XpUc1tEbiEgGamguCtVNEGjLFC3yDx1r1/mNkgEG20JZmCAmriJDLevSs3ZGaXV
         0BKZaeAZlJOGWO29y0ILxcNCH4RMdemIkvo27k31kpBBtSLkJ8ZoOhRcm3ynPGh9VNa/
         44E9O2f+0JOr1i4a4huswZPt/Q/JivIQskLt+QHdYvo3N8oxmlsHiSNpjlerFyYkFrZp
         +wDuNnrvhCtbnmSlkmIYI/41w/utRACSde1vEyPp1PfEe/gIAnpuyKiuEKFqHgl5Qm8l
         gywxjeYOG5jO0P/c8Lt/YQhyuDJMWnt5xMUU9OXXUauuHGlTlCAlgSwDRNuriW1ROtFv
         mLnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303333; x=1796908133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5X3qZvlv75U+JiIWZcvBm+RGeMvKKJ/zXHGLGsiIPVI=;
        b=J9g00hYiOZWlaSsIMm5Uc4GgwmbSThMjWu/SjalsKO+LX7Sf8HA8keW56O2S/buQ2J
         /HdcVkwXsL+iYmyCJO90eO+qXeABHbYmuMyCoRwd15rHWfXRCgBqLE+/Ef6OzzCKgbYD
         dIqN4jFaoV5Xd5uqnNmB8WLEMwhLYSXmUG2NPy6CeoykCi/hPas8HOwW9BpyOiLjsTt9
         uDJDajuc6gwc1Cfraa+mCINbHcOPWRO9QObbdb5vs2zUDF6Zuryt8/MFBNhfbxnIU0vf
         E10cuGc6ppXo/AQuxAJxJvEglVQurnVfxJxIZxGIdMtT9qo7EMo/0XHDPKo28NkKcSnJ
         XAqQ==
X-Forwarded-Encrypted: i=1; AL+hErFxNb5J+1x4R/DbA8V0JQQq24ITmsUsWSspKgWrpDOwxD+Su1ljHWMAYQUxtcv65h1UEVN26FYlTbB0QWE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bO73fPQ24gNlzkBwzqwpAk6HTPkDJXHikIbYXZUELEmB9YEaF
	mki60zlsETRHJ9YkDduIoIu16tYGEP6eGC/RDxG6Yyz9+sQ6aRJhTcL8
X-Gm-Gg: AZFdTZeBXchPN1hKHhZBPNITz7liD6/WFoqPivNLx2bqRAH8tH0oueqzda0ll9lHr6V
	2HAQRKxES9koEqwlJ2V+hbxxXdaSPer1fsEoiBWwZo5Fwc3wbzpkBqcHi8sqDT9zAeigTLnxt+Z
	OqpFYaHfO0k5kpXGcglSRAzjZg0b/6cE5rsVFJNxRGgi2GrHUjfXSqDMzhbPYOzxvqtb5F5lSTW
	tJT7+09BYWbvVkWU3c7xJggsmujAYrFUfxjYcvCHytxJRw8vbBk9b+5ZuGcRXjW+XxMZplGcE2S
	lvmRwMCOqOatQoenDH2WhW89kLGNvm1zrq5syJx9D7O35ndQeYS8XY35AzAClYOQnPW+qqlohow
	o+XkI+Wt0qkNvJ60pLPyHya1zWaMfrY3SlB/+JxFU917Evehcs3ujVpTxTA9GyTmG4G5Vf5eshi
	u2JMb9kZ7sUuxS0xb0/YIp+8130vEg6e7k5fzu8/4/C7zyClH2ZYtPw1wsrrv4Yz5KHwIQuf/st
	zLhiz7Kecn8PRMeUNy9/7aAa+tCpFkk2bRcnuK/UyK6gwsugcN75TjrD//3mgD6pJc26c+oodKx
	hC4rnEzuiW582+vzcsVxz4qZAAJD0TcK0Jk=
X-Received: by 2002:a05:701a:ccc8:20b0:1b5:b713:73c6 with SMTP id a92af1059eb24-1b5b7137472mr10270008c88.17.1796303332494;
        Thu, 03 Dec 2026 05:08:52 -0800 (PST)
Received: from fedora ([2409:40e3:504b:902a:9687:c84e:8a5:c3d1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm122052333c88.6.2026.12.03.05.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:08:52 -0800 (PST)
From: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Perry Yuan <perry.yuan@amd.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Subject: [PATCH] cpufreq/amd-pstate: Drop refresh_frequency_limits() from set_boost
Date: Thu,  3 Dec 2026 18:37:58 +0530
Message-ID: <20261203130758.38506-2-farrukh13hasan31@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Commit 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request") moved
the boost QoS update into policy_set_boost() after calling ->set_boost().

Because amd_pstate_set_boost() still calls refresh_frequency_limits(),
it evaluates policy limits before policy->boost_freq_req is updated.
Drop the redundant call, matching cppc_cpufreq_set_boost().

Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
Signed-off-by: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
---
 drivers/cpufreq/amd-pstate.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 69bfeb923a53..03444a81855e 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -899,17 +899,13 @@ static int amd_pstate_cpu_boost_update(struct cpufreq_policy *policy, bool on)
 static int amd_pstate_set_boost(struct cpufreq_policy *policy, int state)
 {
 	struct amd_cpudata *cpudata = policy->driver_data;
-	int ret;
 
 	if (!cpudata->boost_supported) {
 		pr_err("Boost mode is not supported by this processor or SBIOS\n");
 		return -EOPNOTSUPP;
 	}
 
-	ret = amd_pstate_cpu_boost_update(policy, state);
-	refresh_frequency_limits(policy);
-
-	return ret;
+	return amd_pstate_cpu_boost_update(policy, state);
 }
 
 static int amd_pstate_init_boost_support(struct amd_cpudata *cpudata)
-- 
2.56.1

