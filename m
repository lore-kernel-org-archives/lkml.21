Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184137;
	b=GfbuyZjmRjK4M2vu9ajzYFz6EWkhvI+BvR4kso9KMhY7I3XFes0cWEvjHf2TiqV7hEIt
	 +E8mBv7jpbFa8AGVy1LD89PGJ5O1SjhJ2s6WyTXE4QhONRLo3usE+oKoaj/iMraiYW5pF
	 GVUd5ZOjmoQg7N/Y/mUaHYYgHWQ85k9kOnWRRPJCGs6ahBSZ0JaYtGNv84ElvcLo6HqB7
	 9bftA9PqrbLFlsMu3YjweFDj5EG+RaD2JOhp9pan/imKWSmq4DauPKbb7G44NLm7Fh8h9
	 Row9rVxYcfEPCRv9Jji6pzQ85+wjcPLKX3pzDVhlbGElK3KqgHQZLzDVzHn94m1Wr7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i2Fovf1m9W9nAL8VZ/E17BlQaHfMDYJ/BUFGAK/u6zc=;
	b=ZXIM5wFIj+dEySdSRFxdWbYVV6ZRbJ8wQt3O65LRfNiW22MifYfoYeKKjdOFsimF6StB
	 x0Z+gw3cgsOtTMt9cqbSedUg3pOOpQ0PmVfB+7T1MGdI17+zHh2EFLQ2TG8K64v/P5OMz
	 LADWvIh4KqgEYdBd0JLukv6nxUDMU/uf5MoXojpOHusF+3zz7NXgcH/sbpH3IC7YJC39/
	 A9DIz0LIVSdxXd2inFCfXbNKyM51Q1enwHOkgLfwZl3mVCSjywVbWzOMh0lqJUj1aZKN6
	 LIO0iThvgWvfpF34kvK+Fd1ccaWmXQpyiXVnRUi4b7YGBPief9KouUz6ECWtFk+nVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0Ya+pwT;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5E8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0Ya+pwT
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so19374313c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184136; x=1796788936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i2Fovf1m9W9nAL8VZ/E17BlQaHfMDYJ/BUFGAK/u6zc=;
        b=Z0Ya+pwTxMC5Z+759GPNOK8fuYeCvluBhkJf+Jb3nJCDxxMX3ZygVOOClfBTL74qEQ
         wZz2UgUIR7a+yLQYyVxW2CI3+aF6veHa/yu2cfn/07L8tZFwEEHq0o5n9jjdA8DPR+08
         JTAI2zs6AJZ7Uexe3Amc5M/RiCzrgcq8hvH4YH/IkOAV+PRkJFzostgo4mqRWC+AuZL9
         saQTFL1j6COGEJc6yiQNCI8R4BG/wFaI6zvCy2fJCuCZhkuthJM+aOlu4hFkt/2nCySV
         0IGkbvQ5rm+ucz/C6cup1oNqUMU1MOyxfOGXnVNEyb/x34yOkwIGQcXcZmEeaHhdSK0L
         2NVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184136; x=1796788936;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2Fovf1m9W9nAL8VZ/E17BlQaHfMDYJ/BUFGAK/u6zc=;
        b=N0cwrlBn9+CoFB23Ae6clmxL5r8UEDNRl5GBna5/IrGNxmjkfvhQ+bAKNMi25Gk2i6
         4dOO5gB9opB+WGSCdsxK0CIGHMHZfAVbVT8+IE4RT8qJSpu2klFebZ/64yGfxtv5Ov11
         GPBa15JlVDz73dKYneN6plCS7iaSkYhaawwvDuK0XhXLhvu8gO+3Psc+2g0wkro+lKg8
         wM7dMAac/7QXCCMUn4KTBXxqRBKzi7zQkskH5GPbwZvOvioQ1cbQPxYwQM7EefZLhVv0
         y2u1MpVhpJmu9n7VAvac4fDWx6ZpNx/MxXrw3YPK/hFtGFn/Ad4TcOSf2sRwUZDFpT1s
         r+0w==
X-Forwarded-Encrypted: i=1; AL+hErGU48NQjuAH6Xm++4224BzGaBHWb0DVPP5watXm0Ne2rs1XBfI6+Of79xLtsgzig8hI/YnH7beiGxcufco=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AAkPCPjy6f+zxw9rYpW6dUnfgfjHYz0OHBqQiTw4g0ZaRyXx9
	lAe0rbKZ9oN6xG0ZQVC6fXmh4wWc9u2SEVdddscuXulcR9kBAwRp/VIc
X-Gm-Gg: AZFdTZfziOYocqFQLPjnh2VSJC88oI9FwqsIs3NQkGKPLRnVc2g9+MDi+hFsfXl731y
	lf3jTshciGnunlGcSdyHvm0wD5b6tXdpKohGshItE8754N/OckbeKOcmNoObZ7eBpjJNdLFyqgd
	+cgup8PLaeIc0qd3D7wU3NZfUEceVMGqRVKeHXv9lGxWE9iedQc8bK8q+EAAiIPIlUB6vfsOTaQ
	Rs4bz1CLrzLYcbPD3PC0kAuimszTjWfTITfBcM/pBgv+NgglLGKZ/NiCkRmHB04mbc6Vpo20Uct
	UhOw1KpwTKdJSE3LutZZ0+JyIvvRwct+ZscNeikOyxwCN6CBDB9iwHe7FpYWS8MbHJ+KS/78mvD
	w9x8Xcr7yhtGWfWxLBntw8agFmt+A10SgN21Q/GykD8+0NQvbyeE4rMyJSwLV3HwEybQty8aH9r
	7MWydvV09WNvLfkj729N2qkbBbHHWlqMnSDjR5Byli7RLhwz5tsb8NEBMa7Eor+ekZOeL7Yk7Qp
	3hwSW8FEUexgQfDv8KZv3SvyUAjvJYcLHvIF9OYJs4CCIEP1i4AgzwuMzRSRYwM0zmXiYX9Cfpl
	Ozh/5ER2EuFthAEPlLInXyesQycZ/iVHy4oMtSDhhq0tzrdXbkl/b4wCOAjXG/SYNmsKrGhCXQn
	yKusjA9p+Wp8Msa+enF1IoPE6DNmJYw==
X-Received: by 2002:a05:693c:8803:20b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-3869b9cf99amr31568969eec.3.1796184135584;
        Tue, 01 Dec 2026 20:02:15 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm51193930eec.4.2026.12.01.20.02.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:02:15 -0800 (PST)
Message-ID: <69404180-51af-4232-95f0-8f728e2d978c@gmail.com>
Date: Tue, 1 Dec 2026 20:02:14 -0800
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
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: [PATCH v4 2/4] platform/x86: bitland-mifs-wmi: Allow quirks to
 override the power check
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Language: en-US
In-Reply-To: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The WUJIE15 PRO HPT needs a different power check before allowing the
performance profile. Add an optional callback to the quirks and keep
the existing check when no callback is provided.

No functional change intended.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 04125c602f3bde13426fa463415cdafe0b0d07fe..43f709714edac3d731378349f9fb5cbf6b1fc09b 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -105,6 +105,7 @@ static const struct bitland_hwmon_config default_hwmon_config;
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	int (*check_performance_capability)(void);
 	const struct bitland_hwmon_config *hwmon;
 
 	bool return_code_at_end;
@@ -362,6 +363,9 @@ static int bitland_pp_check_capability(struct bitland_mifs_wmi_data *data)
 	struct bitland_mifs_output_head_rc output;
 	int ret;
 
+	if (data->quirks->check_performance_capability)
+		return data->quirks->check_performance_capability();
+
 	if (data->quirks->skip_ac_type_check)
 		return power_supply_is_system_supplied() > 0 ? 0 : -EOPNOTSUPP;
 
