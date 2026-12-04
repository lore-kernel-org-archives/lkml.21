Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420427;
	b=qgbAn95Cvl6KCkg7kChfYcpxFQdHXlGgsZzg2D7aZKoteO7oNJvDUQAhrKwKMf+fOAFr
	 euVOzgncSRWqvIiuSCIPnOvXz2iLOy/NLqiD8u5Gl+I2ttfCFdAzymhf9MUMT7cOT659A
	 GSRD0Pqpgs3vbN+6BMQ404O9dR4w+ed5LjvpgefDe0YUOEVcNzVz1JeQPhybKxTEwFvqp
	 G0ukWMI7P3MvhvCDstNI/95cKBcys/JiHWcwiFzJE+F4308K8oKv99+lXa3AMtzVogeft
	 XIZFCno2Z0uoVbkD4e+jsPqVo5sg1R2ve7lFhGD0OrCpnYVRyZoVYr6+lFomMs8eLyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5ul8tRlZwy4+ASlV5FNvXTa3rv92Hdl3pM6ESEfLZcU=;
	b=ssxmFgQTQyGEGygb/g0Z1ou1DVD30YtKjNae7hhA9cNB986Q1Hf63vf2RbFtdZVn3Zrd
	 AvNwAGQuHQnZ641tIHL1WJn8yYtZrIOOknPWxu8+xvO6sAgG+7Kwhr6wZfe7a67JDrcKe
	 JyVzgquupp5H94uJM+CEquKy96x8ctOLeJWwE5xvGnNc5NVcfBBmrJuocs9RivuvnU49+
	 Vlc1arJSMJKsDjelWPzhMANXwna1Amxv6A1tARKpklUfdiraJjMAQtE+W3J1b1NnlayCM
	 qohqQthoFHRaQ5EWnMA/LPS2lxmgFAjF87yP7IBuGc+LRO4zhbF6NH/3LGbM2MuXYhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6U39mRL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D350E606A682;
	Fri,  4 Dec 2026 21:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6U39mRL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FFE61F00A10;
	Fri,  4 Dec 2026 21:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420427;
	bh=5ul8tRlZwy4+ASlV5FNvXTa3rv92Hdl3pM6ESEfLZcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F6U39mRLTVsQaMWGosF7YBgJJSUjYJ7UnfVyOjO3zyt1MBwp42Sz2R+bTR/CvIfSo
	 e7CMUMZ6tOqRIJIzULB8kJQJuyW4N0v+fcRIvPBYWutfXhYK5n5+J82NMa6aWSXTJN
	 h2D6IuvHDlSJzUJ0zH99dgGH2sYdABHB4alk3TqtheirZE+PREdxJN84mLVeeR9Jrv
	 LB3oBKIxHYeek/zy9qAcv2vUj5alyJuPwsJ0ogQHYlQawHJVSwD7sswpXyFeyxgURd
	 1OgcyYHgg/9xwrcUFaAYtg200fr4zJFIR9boOMd6pRt4uKQULVMXUf6T/KRrkZSPj9
	 cbWyLm+nDeaBw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Navya Malempati <navya.malempati@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] soc: qcom: qcom_stats: Add support for NSP subsystem stats
Date: Fri,  4 Dec 2026 15:39:50 -0600
Message-ID: <179642031999.1328189.2077728736802630217.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261102-nord_stats-v2-1-0f690148e7c9@oss.qualcomm.com>
References: <20261102-nord_stats-v2-1-0f690148e7c9@oss.qualcomm.com>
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


On Mon, 02 Nov 2026 09:05:12 +0530, Navya Malempati wrote:
> Add SMEM items for four NSP subsystems stats which are present in Nord
> SoC. Rename CDSP stats as CDSP_NSP as both use same PID and SMEM item
> id. Add new entries for NSP1/2/3.

Applied, thanks!

[1/1] soc: qcom: qcom_stats: Add support for NSP subsystem stats
      commit: d975214457901dfbc406f6bd9ab2a1a93dd59a4f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
