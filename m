Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413226;
	b=5d3zJnA9odlZnxfdXhZtwqZ3UFafbVswXwEDClPJhXHNXMttAIIDweEln8iGsUFFHRbM
	 sw/IGTZ7/Jo7BzQQ9ly5rSaGrJtpohVMS03SNlerZ5+Be2uP9XDZ3OYAOEKWJ+H4pj6Zv
	 ccqOZ3IrhMWwCRH3mU4QHJvo1NOKit8w8U/7EboO7SyFXNDl8BD8lCrjnhh6b2/TuJTus
	 nwHZlNhxtUvhRiLxhYSqkQ8vrS1yVp7pKUo8YJAel4GFvglxr+HZAj+m+zxfgrQGmkBcC
	 DrCN/WdPDW08PrsB2bkeKtLHzsR9086s8j7pMVwrYgCjYHvMoLb2sAB1QmKnO05tOtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
	b=RPTSEzqMo6DUKXtl5KuGAPfSA7eqziGR9a1arhCJTA9EQP6AJ9zbc4K5QF07lyqRPV70
	 0Fl0tEyZskwYT3fUFVc2w+kj60oeMhO1i4CfAOsDCbNGzaRYtz4J+O67vewPNApALzzE9
	 +dmevBNkrZQb+6t37a74QDkZWobMkXCVXa0jloQqKKohqca7zoAvd6O1TiqE3NByN1mjq
	 OdQC4ESppXm/5Y1kcJmm4MiIeQwkNbdI+vthwxnqK6gmZ1flTjoow6r1eygqyV8bvuw3c
	 de5emBDjwoAafD8ovAfnKlSsXK7s9vFjjzn/TPpHXRJYOQi6UqTsClmqBP+jdVjtfOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFT9UIxP;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F62F606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F62F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFT9UIxP
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1359711b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413225; x=1798018025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=DFT9UIxPOQyLCOYE6A99I+fYWK45yDriUCjwI3y1WujwVvo/wwI603FtxlcaRsAeLL
         YTlzSEkvCUcXv+IsNLh4MZ/Uox9gqh/YehPv37yhOoTpMy+j6J9yPgHyYPWa/bgRWP5g
         PCLTlprdJdMZOuoB5nqqEqJr13JIaQ/te9epowDvTVM/4nq0v1puqrnIZ0crqbxFsUYL
         bk1Efl+8vUWlBVooCRBtyW1kdTOC7UOahNxnwMsimMjqUjQ27Z6heGQ4ECnw+YhoFO2Z
         4yXt5B6ovKdhWIMVTWV8rhQAvZlLJWTUV2Vv16U4F3DryPH5pLab13ZDWYDuLOLh7rhY
         pTFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413225; x=1798018025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=BAfE2dsllsJVpdcMj3cfZiSc2umwbARroFoYKfEMocL4kwmTWmtcOC/nZ6auq6qbB2
         WxmYQ1XOiug771l7KTwuMJuayFiUED+H2NWsN/wkpfHolMnoJJxqZzqA2U2YXxryArbo
         yaMk2ZslbG4atp+A4YjjMs/qAnFXQs4uDip42r8ZN3qKFElDxPAddRypCoz/ROWvCHF1
         6UvzDsv9PnE0wDYJGi95VJVJBokOZKXIfl4kTdLJAZpE6AXiWE+0R0TRZAVzVVH+DFNu
         QPIiXHk1iTZGzSwbZRUqehkq/BZvSrxLh2PXhKI+LuuIgswnYWK8M8Yd2EX6TujXciiw
         QpEg==
X-Forwarded-Encrypted: i=1; AL+hErH1R+tjR0SF0nzfrRWORfA91+OIK5qdocywpD8Nj+SGiScs7WAnNLrehzAmO8obzaPdSGqpRbPnOvh/WHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPacskafWyNGlYX42mWsrqUnjUVQZRg9tSLbYoHbSkd2m0RcX8
	0RB+2GP7p2mJPnW30g7Evkdozs3G3Ir9TlOcCRhOJnRep2q2d/4O8gkg
X-Gm-Gg: AZFdTZcFUWlnCN7L68kjyJCmOi44eWS1fiB2+FjH+0zD+bwo1Rq441HgDHoojZEDboG
	RysE0+GIWmw2mJMfwQLw8oqdT8sBysBqi2aGQeDOpbFiybtAUoBodxMnVTNqCOrBkSn0eIM/Re1
	6E3eGVvx4TvR/vlhvHpM5GWmsAia0ypAgK3770Pei1hRsT6Zt+L9pYSNu/AOA1wm5SEns19LRUf
	202I9QAvj4p+hGG6zBTu8Si26u4Kzmqe9DKlLqSdl5dbQa4pqkojaIP5sQcmq+Sa4AtkIRzFQHJ
	8XmuoI5xeSkDRaCyMsBOagCE4Iaj3HHtMJz4LzPGE5lBQYLSZotgHW4i7vjyRSBHrLW8Y7y0K99
	XOBNwQ7266XZwawxZrH2yYiZ2glE81qsoFXGjxzXHAVm5c/GgRpklEyzvnwLzNSxCu3PzH1vZLW
	0d3BuRBTeA7fyeRO759jpQgHHdYgtC8uRearunW9LHdolu1/9TN4BvnJ8m/eEXa6BGmc1EjIik9
	Yc1mODgnvVQuoeR9YisAS2YB5XjCzyEABPaVtTrGZuH6E3UfPO3er6dPhEAbrwYoda8B+w32dtx
	wzw/hZqoXxJw/uWobqPiGkXUehc5N12ZQoHQQ5wyzYNORdISiJdLO5fC9T+/
X-Received: by 2002:a05:6a00:4f8b:b0:8e3:b266:c75c with SMTP id d2e1a72fcca58-8f0a3519981mr1436961b3a.50.1797413225315;
        Wed, 16 Dec 2026 01:27:05 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm4633286b3a.20.2026.12.16.01.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:04 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:26:41 +0800
Message-ID: <20261216092641.126201-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <20261210074442.386124-1-shanshanzhang711@gmail.com> <20261211051729.542007-1-shanshanzhang711@gmail.com> <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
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

Hi Linus,

Thanks for the review. I posted v4 as a new thread with your four
points addressed:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

On the Kconfig question ("So if we have pin control we select sys
control? Why?"): the select is gone. As you suspected, the provider
already defaults to y for ARM64 ARCH_AIROHA; PINCTRL_AIROHA now also
defaults to y there per your "otherwise make it", so the select was
redundant.

On the registration: subsys_platform_driver() as you suggested. A
plain builtin_platform_driver() registration would happen at
device_initcall level, the same level as the pinctrl child driver, and
the built-in initcall order follows the drivers/Makefile link order
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap. subsys_platform_driver()
registers at subsys_initcall level, which is strictly earlier.

That ordering also answers "Have you tested?": no hardware was
available, so there is no runtime test. The children are created by
of_platform_default_populate_init() at arch_initcall_sync time and
have no fw_devlink dependency on the parent node;
device_node_to_regmap() silently creates a generic regmap instead of
returning -EPROBE_DEFER, so the provider must publish the raw regmap
before any child driver registers. PROBE_FORCE_SYNCHRONOUS only guards
against driver_async_probe=; the probe maps MMIO and registers the
regmap, so it never defers.

On "This never is removed?": of_syscon_register_regmap() has no
unregister counterpart and the publication is permanent. An unbind
after publication would free the regmap through devres while the
syscon list still references it, so the driver is built-in only with
suppress_bind_attrs=true, and the publication is the last step in
probe.

Best regards,
ShanShanZhang
