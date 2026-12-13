Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179153;
	b=KMvZwtm5huqQ/PLiLYou0gwQVc1FzHuGmy9kxFAkGfLXg6cm+IMUfFXcVeguVD4jmChp
	 uu/QQG1KCDlbR28dvnS4SDb3aagcdbEYc8RZE48kdUhB5R/Prc6iBwo2bjqLN9jDo30W9
	 ZG3lwc2KDqxQejTZjAGI/oFHZ2UgwULpHayaXI077Ffq5+Gh/tKrfChzbDJMx8QkbuvzJ
	 yWzsfXUy1rhT9T9XdmqCH6GIa8L6dz1wftputj9BktH6965o7mvd43soAG/mg1noSa0CD
	 965s62aapREwXmsnFRow7DbJJ5wiD/RUYNZAw7/78Kjr4YD+2F7IV7ea+slQS1snQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YA6F2yBC7SOR0PCXh9/v61VuvDLq6HnfHP8t/lGV5yc=;
	b=DznK+eZKPt+IpZkfxjmpBDkQ47dCEA4Gh+MuuCX+x7c1JFtyz4pdgPuTYebWerA0sM5B
	 r5SJv2W02YxYepBWpCYclQuvDKjf0GTExJWR+MpPrzc77ZurV2kJ8UKkn3qbw0cad6qI3
	 1ATeBJRt2OvMZXRoTH2z8+uoYvqTcaxIM2a4zDSyhjcrCi3w+XbL0g/Hr8dJD2QRJwNqf
	 hugJ9X5/Hez9s9SPONkiDX46faM1dE7zf4pIUM4EeGrOlzrhD+RaZf5a68wrx3Y/T6qKo
	 VHqrEnYmn+ZXxaOmIabCYYhqEE3bc3AjVRmd3wvmKEmn/7nqUtJmjqQaHumK7gAHt7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoiZB2DI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7BC606A68A;
	Sun, 13 Dec 2026 16:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoiZB2DI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DF91F01565;
	Sun, 13 Dec 2026 16:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179153;
	bh=YA6F2yBC7SOR0PCXh9/v61VuvDLq6HnfHP8t/lGV5yc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AoiZB2DIJZC6iCmfw23HlTn3/Ke+Rd29QJxbHObKXecxEQrOmvS5GhaViVuwKAIHh
	 wL7dbQ+erZ4HfT8O9mvAEGozRnEE0zMt9m8c70FV1hpnxizw4H6BYNHsJ3LBzu913f
	 AS7Od/Fw0U9DiD7sKuj988ufu5T8weL0e999ch12DRY0hrdh//uzm0W4TuibJB0Hlx
	 aHywLy+yKMGR/CeDejx4JK2tnO+Ab7phrUioOoixwT/SozZiw/v6BTCOtlHoqnSEzH
	 /N/5E1aYsT8Dwobmy1B+QwK6i9TIs8yRdc5dnlAOgnzr1YiP8YLsh4dBNCP7mr2ZUL
	 g8wjy2+sYiS2w==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Xilin Wu <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Shigeaki Asai <asai.6265@gmail.com>,
	Kel Modderman <kelvmod@gmail.com>,
	dragon@radxa.com,
	Stephen Chen <stephen@radxa.com>
Subject: Re: (subset) [PATCH v3 00/10] arm64: dts: qcom: qcs6490: Radxa Dragon Q6A feature enablement and fixes
Date: Sun, 13 Dec 2026 10:25:45 -0600
Message-ID: <179717914068.1271300.2205512736712409391.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
References: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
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


On Sun, 13 Dec 2026 17:48:58 +0800, Xilin Wu wrote:
> This series brings the Radxa Dragon Q6A (QCS6490) board support up to
> date with the latest official firmware and enables additional hardware.
> 
> Fixes and alignment with latest firmware:
> 
> - Allow QSEECOM for UEFI/efivars support
> - Align reserved-memory with the latest firmware memory map
> - Drop QSPI node now restricted by TrustZone
> - Switch to board-specific CDSP firmware matching new WP boot firmware
> - Correct GPIO_27 label
> 
> [...]

Applied, thanks!

[01/10] firmware: qcom: scm: Allow QSEECOM for Radxa Dragon Q6A
        commit: 754889c247c752230413e922c11122c6f6b7e599

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
