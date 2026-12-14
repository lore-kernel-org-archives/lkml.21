Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280663;
	b=h65rlaa6j+TOrKZsW+o7bSC5sLkN61m5lQX+wwStgHLs2Jz7kdjEPGJTx8QxwwbcZmTd
	 p+qUUTr6ZgOb0dyk0QEqdARxOw//9L1ZK4k5SXf3eQDJ6m8bkm95EwwuOEdIk7lnNRpT3
	 ulTTywM0J3h3Uu0ySiozCqNAbZ3u3VA96yum4j3rA3ulSnYOku6xe2xiNsu6qTWMHUKXy
	 M15k50cKywDATFwqj7N6aehzdrVg4hnGtBYyMREjt0KFNC/7pi5dzYBwRS7n2wd3oTED5
	 MA6pyXvMixSJgnfm3Wv5DieKebsgZDYbx5ISdRSA+NzPqJqKiB8R3qU94Gs4LMvsgag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P6mRB4sqM+ElEkupLtfILykxFa07JsKVpJdYhp54Au0=;
	b=CHOipT/CkyqWPRqCBg+McFfpRmcnMltWrkLwDm2b1ghV/UoytXjz4KY4Df9nJpVa/3Qk
	 8UofMsOmNn7vlgBygu+AmIamK9GgsHkA6wp66T2U6VXu375NP9qR3kmEXV5hKhlziV+NC
	 NbjjMReujpgzXnrblh0haXZkUwrjk40QANN7qrD9fsXepqdkenFFRyfF87jGW99axn23P
	 +6rJWRV+eYEANt/EB5GXKWzgxSk6Uz/BqaILYir2o+5f+G6GyvLdm0iAZjrwPLU114EEK
	 PWFa2h6aER1dHIfkPOtIiG6PwodBHutlJenHAA+YAdmkXHEhU1F+iCBcm07m8MWkMow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKNHvyuy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9FB606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKNHvyuy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B931F01564;
	Mon, 14 Dec 2026 20:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280663;
	bh=P6mRB4sqM+ElEkupLtfILykxFa07JsKVpJdYhp54Au0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OKNHvyuywlAghzKtgeJzkJBVmX54mITqLBylAbjE4JSIgwKVSVLzPscDDiFuQ01Dc
	 NUxH65ExhVoP6PlwbpNIPpyrr5OzygbM+pa7PH8+L/JmjgiH+6JdY/yfr7fimPms3j
	 NuN1fbf1HUDPzynon9ViGYaZSlnQtXzTa9QMCPr/DU6qFuhyhzjKY+QQf6mk1/1LSk
	 PXmy/zav6itSNzbPVUP/meIOR/YE+JvWeylRBBHspn2KRXQgmo+r5mdg8bIIJxAu5D
	 PDwJ85bBVAHChB/6hQKj7yeIHtsRdlyfiTDZ0TVJP+TGjUDRKCKcMghuj4Nednp1gk
	 64ZhvpgcMB3kQ==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Ada Couprie Diaz <ada.coupriediaz@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	James Morse <james.morse@arm.com>,
	Usama Arif <usama.arif@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	Doug Anderson <dianders@chromium.org>,
	Linus Walleij <linusw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Huth <thuth@redhat.com>,
	Dawei Li <dawei.li@linux.dev>,
	mrigendrachaubey <mrigendra.chaubey@gmail.com>,
	kernel-team@meta.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] arm64: sdei: fix entry edge cases, pseudo-NMI
Date: Mon, 14 Dec 2026 20:37:23 +0000
Message-ID: <179727139403.4173063.14392148628616078193.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123171557.140944-1-ada.coupriediaz@arm.com>
References: <20261123171557.140944-1-ada.coupriediaz@arm.com>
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
Content-Transfer-Encoding: 8bit

On Mon, 23 Nov 2026 17:15:54 +0000, Ada Couprie Diaz wrote:
> This v3 has a few small fixes and commit message clarifications.
> More details in the [v1] cover.
> 
> As discussed in [0], SDEI entry has a number of remaining issues.
> This small series aims to fix the biggest potential issues :
>  - Patch 1 : with KVM in VHE, VBAR_EL1 might not be correct
>  - Patch 2 : PMR was not handled at all when using pseudo-NMI
>  - Patch 3 : very early SDEI interrupt on non-boot hotplugged CPU
>      might end up with `current == NULL`
> 
> [...]

Applied to arm64 (for-next/stragglers), thanks!

[1/3] arm64: entry: sdei: always set VBAR_EL1 on SDEI entry
      https://git.kernel.org/arm64/c/39bc9df3c4b0
[2/3] arm64: entry: sdei: save and restore PMR for pseudo-NMI
      https://git.kernel.org/arm64/c/716a75ccc04f
[3/3] arm64: head: set __entry_task along with task setup
      https://git.kernel.org/arm64/c/107c0fa2e3e2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
