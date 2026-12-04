Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420412;
	b=YDd8fWFVqQYFwok6zk1FW9x+APJmHXq72K5vaoE64JbLp7CZ3aiKpmWW03gEMDQjHSvC
	 BFkheMBhjQ4CXYDreJmIekf49Q0BxrGq9do51mpZLPK3TzphQZW/v/uJ+L7Wd4e4umLi2
	 5xC6JeDxNL0iJ4p9PED50tU4PrY9MaAHH1b29iP+MjKhBbtUieXTKaxi8AFTMA+sF5i+O
	 aYUBMTo3VMfyhfeYJ20c3KzeHNQFFCzcG7Yk3rgWB/GbZqXSB+B6TA/2jFnDqHr8b9C/B
	 zrQQ0KpF9jlS6lTEQu5MiDldWZfiWrlVMdpbsWiXdXTMDZxsw0u2JvbUMF2trNWwKVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3zeytf81RI3hSKhYlAS0xddbESaaV3eb2OMmSi3aWB8=;
	b=nkY4Pi4thUFtJ3SIyXGZuPV7BUkgCwAnSI/bAyErtzdN6VBTa80yk1qDfRSYHjoBCHIL
	 yHyU9sJX8vOeE4e1z18xcoMbA7X8OcWX6E4P6jzxPcIjXwL7PWmFTRXQJL2M+12bn0B2O
	 JaJdtylUrLZfww0TjRYtZmIZq58Fi/QFg6qI2A4F6uSZ8uElb9onmCl7KysJXjewF/tHK
	 KI6/cbDYYIr5zKUgFn6ktd4eurAncmBM+aKULFiXd4xTZSQKv49eR0VGpUi6eGB87Ri6Z
	 KRRTZr/Wyom1QM6JDi6tM4ou5y89iEzwMa3h84UfPtudA348CRKegelbD0Btr9MtosA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWc6e01z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1387606A6A2;
	Fri,  4 Dec 2026 21:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWc6e01z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49E01F00A06;
	Fri,  4 Dec 2026 21:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420412;
	bh=3zeytf81RI3hSKhYlAS0xddbESaaV3eb2OMmSi3aWB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VWc6e01zivjmfJgPph1r79hiHeoAcfGlCyQUnaMUmJl4gCHiq5FmiDsIInBrVqtUQ
	 fu1MrCAoLL8weR1G4c6lOO839oF7fPzm1JxJfIhn6rzNw3cQwzvWa7JlJfAv9Rs4Mt
	 tcTNT76AhIJXShDYvqAxsXrOHEG3MvLmhB419WzNWEcwcVtzPXeOIz7YWMmgzRIaQO
	 syIbM6bJcT2jBnOmLsO10pe9LxmI0+accJDzgcCN9v9vi0hs17pE9k17oyzp/kQ+VR
	 fAEYZisTG8i26AOerMzLLL0AJfaBKKTvL+baWHVDjG1fQpfre2Y6RKlaaXTAqnQ4Hi
	 +B+tE5HeV8Hjg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v2 1/2] dt-bindings: arm: qcom: add ASUS Vivobook S16 S3607QA
Date: Fri,  4 Dec 2026 15:39:39 -0600
Message-ID: <179642032048.1328189.18066374699874153037.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261120201127.90969-2-ingo.kubbilun@gmail.com>
References: <20261120201127.90969-2-ingo.kubbilun@gmail.com>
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


On Fri, 20 Nov 2026 21:10:52 +0100, Ingo A. Kubbilun wrote:
> Document the ASUS Vivobook S 16 S3607QA, a laptop based on the
> Snapdragon X X1-26-100 (X1P42100, Purwa).
> 
> Developed with the help of an AI coding assistant (Anthropic Claude),
> which drafted the changes from the Windows ACPI tables, existing device
> trees and test logs; reviewed, built and tested on the device by the
> submitter.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: qcom: add ASUS Vivobook S16 S3607QA
      commit: 2d5554af81e0b60ce2419f1f976c1c0cea3895ae

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
