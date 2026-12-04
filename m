Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420411;
	b=MaAgLteSWouh4UpyBfVm0zMNiUcq2nxOgNOHlpXWGZHGvBcbrcl1wnJZVVskJBmEC50S
	 QmAS9iGPQXx4Fl0Fk04vC3+8GImHoElYFaE/pjruo2wEAQaDp7DMypwgvTIm3ocX+TY/f
	 lYzPBJqZYUGXZF3Ccn4KLfKghKZLyxE/MHIUecuphlA5cHE/AEPdQmrQrEnSym7h9DORy
	 2ZVkD4d/EpO19+ToV+BdGiz3vLV+3SpPDIO+KfTi6ShSXKnm10ialrhTsQJZTqSNAJW9D
	 97Z82kRQ9g2H0SDjF/QH5huGBHB7aYr5sfJWGB3xD7Fh0z+t6xfAzwO7MNiWGd1aWfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=99wZtmlWQ/q4lEOZbj9GHt6jnO/jBuY70cl4ukMDng0=;
	b=Jk1L2fpWbECisQigLCEgRwqS2+DqdgacWgi6otUzM8Ggot7aWr8iA4hGU2+9/EZheKgm
	 DcF6ssA5YXL1SLpbEDTR9kFO7PdkrIo8Ps9j/lc5RZDCb2RarWz2CnofV+2i+idaV5BKp
	 AYDukvGo9PU4XauYW7btZR4JmEgkNzIY10vpT3hlCiIU2yesWl9Yq2LIKpRpKfRH62A1Z
	 UOT9kwZbKHQtJBr8h3hpCEVMuaVFHtjNLN+ShfMI0s/PSUCyE0XoRMhii2fNbXn9eqcu0
	 OtSlXnhfmEq5iZ3fq1v+hErpK4XR64oE3tWrSzEV0qM10FeTJhYyPBeLs8TtDm2BuJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apvNofyF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A12C606A69B;
	Fri,  4 Dec 2026 21:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apvNofyF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F290F1F00936;
	Fri,  4 Dec 2026 21:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420411;
	bh=99wZtmlWQ/q4lEOZbj9GHt6jnO/jBuY70cl4ukMDng0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=apvNofyFRqTVKN7t8iyrvm6kNta3LwQ0x7OP1tBhrMZBhMlldUVUtuAFnlQyOEPnc
	 LjddXTBf8Y2YpausyXZgZPjqybO5NjPne5puOY7Tl6RgR5BViYfkDMbBzr+Wmjq2t/
	 BdhHAVTATZf8tNdf1sB1wsDJWPRssiOdnQoC34mScjlknLAX27QiDK4KW5GxEBT7B4
	 lZ5+wP9gY94QZ2FUhsrQwvfDyoe4i1THMoeNUz8R47AjMIW1iwKTvWFkdguIWrM+o7
	 cjAZoh8RiazDFvWZ/5vbCbAgNmUsnaUVEdo1lr61XHDW+7DSvVETZcYsVSvu4w5gRk
	 areOkZvF3OVzg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	"Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] firmware: qcom: scm: allow QSEECOM on ASUS Vivobook S16 S3607QA
Date: Fri,  4 Dec 2026 15:39:38 -0600
Message-ID: <179642032046.1328189.3558994485693883960.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113214514.229363-1-ingo.kubbilun@gmail.com>
References: <20261113214514.229363-1-ingo.kubbilun@gmail.com>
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


On Fri, 13 Nov 2026 22:45:04 +0100, Ingo A. Kubbilun wrote:
> Enables the uefisecapp client (EFI variables, efibootmgr, RTC offset).
> 
> Developed with the help of an AI coding assistant (Anthropic Claude),
> which drafted the changes from the Windows ACPI tables, existing device
> trees and test logs; reviewed, built and tested on the device by the
> submitter.
> 
> [...]

Applied, thanks!

[1/1] firmware: qcom: scm: allow QSEECOM on ASUS Vivobook S16 S3607QA
      commit: 9951341c689eb1619f0653b9811ac8ea02f29499

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
