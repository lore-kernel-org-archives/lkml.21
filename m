Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269736;
	b=U7VrWw7FuXjQswZBdCzWPZyEUnyuninkORRHiTmSNKwdfh23Jwu+1THFwAmGuBT5tEe1
	 Slm0dLlsj8g9kR+DHqxZ4dGaEZf+NxPqpKGUImoUK5QcJgw3zASy0yAmrZEcKKQ0EJCHy
	 zK9/BNhtpHFywOObUXgiVzszQEMoyz4qLZxUO9RsXwS1yiDYAB2W1ewlVGaQtSQW9IoSS
	 Rwz78iNhXyUoeFRmOne6VW7WlBuFUO3rcDpY55Sx6NL6l321qocv3gsOO9/rjvyWPjX0G
	 VyXzIjnQDRklWGUOaUZ3Hh+iIBj/yIA/wpPn5MsPL/7pPfT43xfu8marKkyewKJpJaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uByUhk1o75ozDONRn/RMCfjCAFCrleNlMMSsjxYPVDE=;
	b=lzN1ZCjU6+PIqdQJikbtJ1F7bP9z4M0IwiHY+f8i0xqgM+FkNMCpaY1WXuQoP82NCtkS
	 v3RrGgtYy+Fsg9jDENiUQyLd5Hz7JS8Emvkki0irPN7xNd9c3TX94NZVXF62UgPzHI+yK
	 KU0M1p0n5NiNzw6xvZmjO1xwF9MUyey7Ygm/CVMWRc/7EWgWpKj5P6Rromfum/nfe6yWD
	 Gb01wHsmnpyq4hValiwXG0G8Z7LggK7j18l3f3l05iFkEpKfEEJ5W2Dg7iy97fz+aeB5c
	 /p0f5PXSVk7oKKBIma6ZeEyZpgumjtnV8/TwM5kjBcbkTC5UChwoe7AzwYLSAkwuazQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l57Ao1Y2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A566606A33A;
	Thu,  3 Dec 2026 03:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l57Ao1Y2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75E521F0089F;
	Thu,  3 Dec 2026 03:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269736;
	bh=uByUhk1o75ozDONRn/RMCfjCAFCrleNlMMSsjxYPVDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l57Ao1Y2/QPyJqZq0FxCaRmj9kPYNuLi53KdWWio9Npa6OidZz7TUlGDT8exw8Udh
	 hFCSZ7i0KJ2j9WmKhUne6XLcjHe6v7MtzRXvxeoWyuu084LoZYEPzqs89w/kyKhqEI
	 GvPy1X6EK1L4H6d0hpfk6N/45X/bUuRxJWdi6Wul7kapoCe1lvr6ehgHwA0nkfp45+
	 33jAm7Ek/Ssf+DRcdcH+8P4VreucIZECTTx0Y1qmiI9TlIsNmLChUpe8jhywXlAlvB
	 9lLbdCLaNO6vVuPEjk4GhCYIPHRfV2HaXJvQF2Zk+SlXxDqR3hjGTTCGngUgGrwwT4
	 5P07W4ycgUGxw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: defconfig: enable the SerDes PHY for Qualcomm SA8255p
Date: Wed,  2 Dec 2026 21:48:24 -0600
Message-ID: <179626972562.564856.8704452389499895368.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261120-qcom-scmi-sgmii-phy-defconfig-v2-1-01d7865193e1@oss.qualcomm.com>
References: <20261120-qcom-scmi-sgmii-phy-defconfig-v2-1-01d7865193e1@oss.qualcomm.com>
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


On Fri, 20 Nov 2026 13:55:02 +0100, Bartosz Golaszewski wrote:
> Enable the SGMII/SerDes PHY driver for Qualcomm SA8255p which is the
> firmware-managed variant of the Qualcomm Lemans (SA8775p) platform. This
> module is required for ethernet to work on the lemans-sa8255p-ride board.

Applied, thanks!

[1/1] arm64: defconfig: enable the SerDes PHY for Qualcomm SA8255p
      commit: 6707e1989cbe7ae324f5f6f5863b70013b55ee16

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
