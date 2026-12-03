Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269734;
	b=qTWBNrD1//WtTQt4tJ4TXHLpyo2iL0pmkPAZeoG0qtA4Lg07me9kkfvmSfXvPQG0ndGK
	 lugaUE7yUxI3AF1TEXpSNpKTtejsGvlNcvgYGiMNJxsRiCvBfdgfPHetalhOYHMyMw3th
	 MnGEZRTHCwiuhvHEyCCX6GSbNXwFkE/NvtUIcvRAD8GCmq0xcUkwWWb6R1CJ8nzosFQUV
	 TP3Se1UYPzSnsvu2k6rJ6OSVTc+CV7nd9QxJLhtxIw24jvz+985WJlAfN7I7S0ZQ9BAPX
	 llQjp1XExMmH2WyE9NjgNVaPFPoilqqmNMvTkQPBvxGv/Fn0Rmy5VpxQNlZqffn7HDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VHQ1y+SkYLv2Zrqrp3nrMxxOfhL0P3VWlnCQQT6maBw=;
	b=OAlRnaIk+6zZtS+w3c+Hzxi6eA4gWFBaPIJkg9ne25cwYJKzvwFWpipoTox3C9raTeaw
	 3DZxtKEF1B/8ck+UOOdqANBaNczcZGg5HkoLw0N83oT/O2koTowQoh3HfTx60KR3bEsX6
	 cdzmWCBm+q41rmBcMGOLE+sPe3pEo7zuhWUlXnS+GloB31skGBCLc8jWWOqpc93aZvCSb
	 ATldlobvI2un5rb673KHoJVJ0k4k/N5c2CKtyM8ICc02+UzH4TntMGhlQpTZfDKqVq0zU
	 CPRvPS70UaIZWl5wrOtFyGFcTQccNL6Zr85pLIYTe+7Gjul+DutSza/xlUskiGwKH8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fMh/Mn9K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1262D606A333;
	Thu,  3 Dec 2026 03:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMh/Mn9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80651F0089C;
	Thu,  3 Dec 2026 03:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269733;
	bh=VHQ1y+SkYLv2Zrqrp3nrMxxOfhL0P3VWlnCQQT6maBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fMh/Mn9KQg77TtfGPOUAupRmq36zvJOv2NKiprgEUNa4k8n7Hc2qDkg5vIn4akhq/
	 fQMMbxy+wF+gBUxup42Y26Vf6zuSZ06/eEa3FmPMgnTjeCp7BeKPsgz7GrcnZ4Jaj7
	 KnRkmKTw/exQCSZikODCUQR6+T4VchY0HWG8OpFJX2N+rX4pqBydErh0XemU9UYtsP
	 9SQSYFaxFPaPUz6rkxpYV7vNU/yDlqQM5nJpMEzsckEfeKYXM79FH3+SHJIGa9ow4h
	 zmiOZlnCWKlHWsV0mEUFq+zyzNnMMOP//LgCWEiDPUoua4pq57reI+WeRD/3YvA/V4
	 bsFWQqONDNOsQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Sven Peter <sven@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	brgl@kernel.org,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: defconfig: Enable FUSB15201 Type-C controller driver
Date: Wed,  2 Dec 2026 21:48:22 -0600
Message-ID: <179626972544.564856.5116932385129692299.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125090017.26981-1-bartosz.golaszewski@oss.qualcomm.com>
References: <20261125090017.26981-1-bartosz.golaszewski@oss.qualcomm.com>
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


On Wed, 25 Nov 2026 10:00:17 +0100, Bartosz Golaszewski wrote:
> Enable Onsemi FUSB15201 Type-C controller driver which is needed by
> the Qualcomm Nord Ride SX and RRD reference design boards for USB to
> work.

Applied, thanks!

[1/1] arm64: defconfig: Enable FUSB15201 Type-C controller driver
      commit: c4b64d22865330dc4f99d09be58f590a9a8d3964

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
