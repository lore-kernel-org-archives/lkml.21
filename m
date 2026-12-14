Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251520;
	b=MZL2t9Rlv5fhTIdchV7oaJwNjX1xBeWpdzDxp47L6rkZNVOt3ZAySilSjKUID26PHAIn
	 EwOuCO9lvCxWzKCiohe/NKVV6O5Wn096jN3su+me3OwPjdJfpHx5EU3/pQ0Zb9yPO/C6J
	 0Uzi+p+wzqOza1DQgpqCTALIZT6bQLsKwR3GIsfGwybimaILuv/hY7BDT4PgFAcA3eIir
	 m9stmkbBmrvTmWhYFbG5kL3cadnfziCRh3Q/tRPRx98D+u1+P6UGbdRZ8A3790J8U5vkR
	 /unzavgq8MWRytRPUguErABZ+E31bWXU3G6ktsGURDACSLZXgVJQ4Dta+XqiOb3C5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
	b=3i0VxBXcNdw5BLh4HVsQTF0wsfU2sFI/8De1TVki0z+WwqwE3ouTpOeNDocAuWgsCyy1
	 kfhB+i5zIYKJII6g1yhQyVBJVkrt/CmaPpG8UFURaUMdGmzBe8b9BTVXJ+ewm0DquInEl
	 gLZ/O7pPkeOFnfThiAQlBMQ1Qd5dD5Tqr0AKyTmZaUuEtwvHDIT1NjcFwSnvUXKQ7irq7
	 JBP2r+nqlztNsBq/udhtb/M6MYmYQWo2boG6cDZahcf+pnhHxZMGaa3+7yEnbIUi/ERTZ
	 vWLr6QJe4JMNkGEIGCNxfBSUreRqyharPbPlqm4oenrYKF+WF6rxfIUIESClAVaegYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKyWRjAI;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26AB606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26AB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKyWRjAI
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d60183f9so4767187c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251519; x=1797856319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=LKyWRjAIUaJX6RA/shzri3IecK/+tvYp+eKGZ4Mz5e7FuHX7mm4a8BCMizDeN7AUis
         oG9JWNkLfgUbxL7ZklR5GKrebSXHrQCVtz4z708bg/72iNw00nlS+AFyODAY/DiVfSxN
         qy2o0YNzK5l3CybdUS5pw6AUZL9gRawBhSIptsyKLBq22L76+Q+EyZ7ZvD/6EwrkGyxv
         hytq+yBtpfmgmSrji6XtZaDCAXJNrSKuvigv8UKMeMQRAnMzBwUyAQEHYb5M/t7gMpdV
         YuhdiqCBoWjiCoPgQbmpjvfeLlG+FORsPQM+HzmH0W81zZtYqRor1++RvRpKtwisoXSB
         eQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251519; x=1797856319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=ECqJMXhCkLWY9onMJm8WFqHTcohPoOHBzQyXoUxCn4U+RzRLxM2uXW9HlxJneJQhaN
         pGvgKXOkpFdg3jzDq63NlR6mZPvEtjo66hZgJXNDyt3x49HTLC0F4Q1KhNB+nRUjzwTv
         b4YQMhfiFoE6emsN4AE4zpzbAwF1kFKRuCOkEMRPV76tOHvpyUoaqePhz3ZIq2zK1NtY
         P5KXaoIYiUISv9ds7tahBDZfVeDI5yEEFjxfHAf0JWhp1EMfn3iUg3v7BS7kD+VHGWuf
         J9U4QBFeP7GlCyeCgFnPPcjECBcW6unrqkOOLMAwNpz7wvxP/tJYnFXnIDnHDSYNvWZ5
         8qNw==
X-Forwarded-Encrypted: i=1; AL+hErH8HuTqnefdebpWSY8As4cUmn/dQZ3F+8iYBJJ85kuPoXWy0fMucNweNTRzOuAieBBhnY1jCDGGoDcLa1g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iTagKzygQrmWL8kzxTkG9KzeBDzNHPJEQSD4JwCuIZsOPwAUk
	eEwuRgG3hL4dHsrBJPhCjUjB59Cz8U8yEDj139NZYH1u1IWXA4IyCiff
X-Gm-Gg: AZFdTZdUeBo+YgGeH5VeXqhJXXC38QyyV2pfLoi20GBFQYp1cL/clOm8yNxdn84dyhz
	A7jgTJefI0HoCBcB5z03gjdUVuGkBjIPtlZZGY4JwvUQKqYyDRa22gzwIs3w/Efd3y+RaKjHeWI
	P1NU/5YH9k4KitbxFV+QvG5tLXDnWQMlIPMqNWY6XKrKGuBBaJyN13K9/H0niD5Y1LrV9qD7LVw
	ZaY2MY7ouLV3RIcKofeuPW/t1QckjoTL7mXBxraXCEy6G65yOlR3mEqT/UUijt09XYa+zlgKkEF
	BasHKmxYLnG/NgU++jgcReew7v08c3G6ExR9iIvIqABVlR5mCRXdx1v7g96Hr80q3BFNEndwHBp
	W/j9SKDwk1tL1G9t2GJ1qByba4/ouwCUO2G6pihpz5grqqLkMR+FGvmFJhrfWf7N3KgII3OEdZ1
	PLHOiQGCRVbB2ENJHEEGQ29S9i6eHnQUgiTBColVHMMpN7TPGBChdY8YYA03Up7Lbs/W9kccdPC
	1NPWLFwFRR/ja6uUhFXBEaa8nwOx881qT33cPoG0TSWTMZMwTsb6FtGun79pj3gEz1EbrKjIVCM
	vT3czSYBCXvsn70hQolQG2j+YFXlE9C1w3DwpqRMncUiTf4l056yMdNlE+TH5ChcRADBUw4A7vI
	=
X-Received: by 2002:a05:701b:2415:b0:1b6:1656:5104 with SMTP id a92af1059eb24-1b621b93687mr4792979c88.41.1797251518650;
        Mon, 14 Dec 2026 04:31:58 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:58 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before releasing the file's BOs
Date: Mon, 14 Dec 2026 12:31:22 +0000
Message-ID: <20261214123125.1896111-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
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

Hi Arun,

SIGKILL during MobileNetV1 inference on an RK3588 laptop, v7.4-rc6
with the whole series: 40 kills with no job timeout, no IOMMU stall and
no iommu.c:157 warning (without the series: 8 timeouts and 7 warnings
in 10 kills). Details in my reply to the cover.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SIGKILL during inference

Thanks,
Weihong
