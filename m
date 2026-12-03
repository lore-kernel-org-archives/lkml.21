Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269748;
	b=UA99edG1YG8KMudsJClCJY+Z/UcYl46k7RekppsqU9s5+3ZgH387CMwt6yTHLK1rTYKp
	 POr2jT5NUxuPFo0ZGGeNjdCsE50oeUZ4tYdzOcrz/KNUaTjkok5PL+ifaF6Dgwi/0j7B9
	 4zdojCRnuiP7H8aTFjiXg5d1Vzha+pOvrgdhdwOtHv312RiGk/ILcH0LfSKW6jIPrbTIR
	 /rb6NkURDZkVGQvQ1ETF/RkNG8moz+jabO8GPwlZh29VLnYTSdNUGvgdRqKqMLw1BP6RL
	 M5YFnLUQ7e8vd71o26vnDctDb9gLofC6tJwedM3rgH/GjWNIU1hwt2AOsBbT4PeoQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LnHif8dWydwuv2l0wtZDjHiG7LkPKmbLnY4KpBd2CA0=;
	b=IUQpsZ+heBxOESyh6iyRq02CdP2vufzNWOPkqXpZOc5loOLYjssGKbeinkF3rHq1IFd/
	 pCm9Qw0Kn4EV4ipMFXT0FYQaFsRAcHeafLVnrR7nLYXommGRYWA/ROKX56UGgQ3YbqA2A
	 B9Ve1kIkNBWjGn4tSeqCdqfC9M5HyXa5YRlmnrkqI+/5qC902zlOWMVD+TzARLZCn1iPW
	 IGTgUtHyC9b4u09Yz8tB1+avNQ6INyxSGyVEHa/a11LgPq6vwEALUbi17Gl4nkUElGf2O
	 CPxCb8UGxbcqJP0cssg31L6rOwpypq/m4d0T7/mmsZQIecOUWfKMHXRJP+HJJlA0cTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXBYKpk2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3371606A330;
	Thu,  3 Dec 2026 03:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXBYKpk2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF34F1F00898;
	Thu,  3 Dec 2026 03:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269748;
	bh=LnHif8dWydwuv2l0wtZDjHiG7LkPKmbLnY4KpBd2CA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UXBYKpk2cUpKFYx5fODnPn9+UL4QVnDR4+QCo7BxGGHilJCqrhYj7+M7st+W1CgI3
	 UgIOcr6McSEzSuS8FZ1simFeHYutDBNuvPPmc41iN/676jLkuX+i18/mhec3b8ZKIl
	 +wW0q9eQW/BkpLGsh8krEBi1s5YoWyFaNzSmLJ9UdV4Z2KtL2izS0TDfULIFFF4weJ
	 X59BxPxTI6Zzu7r2VTf8ndj4EccJ1N44pBbYm1rBg2vlIQIeECYOqCpk5WVTvwDCs2
	 A7/PtrW9iIgnMxPwE59E6dszvXIriiLrK/Jt2yBu5zURDKxQqiI5MAnFy1MPXsuReL
	 pkpYEMNQXX8BA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8650-valve-deckard: add more reboot modes
Date: Wed,  2 Dec 2026 21:48:37 -0600
Message-ID: <179626972575.564856.6254414924360613458.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118-topic-sm8650-deckard-reboot-modes-v1-1-a214636f248e@linaro.org>
References: <20261118-topic-sm8650-deckard-reboot-modes-v1-1-a214636f248e@linaro.org>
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


On Wed, 18 Nov 2026 10:46:05 +0100, Neil Armstrong wrote:
> Add the supplementary reboot modes supported by the Deckard bootloader.

Applied, thanks!

[1/1] arm64: dts: qcom: sm8650-valve-deckard: add more reboot modes
      commit: 5d0e1982faae306ae40a9ddeac8743fbd4cc1c81

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
