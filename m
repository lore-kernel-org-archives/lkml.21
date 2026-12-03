Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269741;
	b=wE6gldUZjDTI4MfMjvaYQlkQEfPlUZG8yxrzRVt9KTbt/2/UpmdAtj5qXr4ZPbd9X9Wy
	 2y95c8ql42q60WHn3dAXmpRMlGjCviTHL5F+NDX6Qc7gYNlfLsV1qmnLaliHQZpQM6joB
	 tPVQjeDyR/rpRdz/2S+SjZvn5aU310ZQL3JFRU+jcTYl42avnHd96s4ntuHAFd0Gg/jSx
	 XEzZ+bOl1VHwq3HIDycIX9qeIYNtFnrB9M92dIf78tnz3pFHadZGsPEO9Vedzv5XOif8H
	 vbIa7dosoJOUZ/rRwd9NaofJG7mGWaKKxOMMXXIfzriUaIvXJ1qY9af1wlpi1eTocRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X3xb0MbbBy4R/LrpGtKkdhz0/GL8aFcZ0ed/2gsPCNQ=;
	b=pDMZFv2jgI6fqI6xwbH/xQfxlkwO/mnaUzafJfd/kJq2HWZKWEJ7L+GLzj2HzmMxQdef
	 9u1zDmb9lcu+20/F/780MK27yLXIRrQtXZJy+Rjy+gmt9O14Nsb/hoGW96srtRYkvMq8e
	 t5wfk51Wo8s3zLOZz4wU1hODEnrhF1ZNrQ9wrHmeOwwv9u5wo9IXKFz3muskkXK8bM6h8
	 jJuKIyJlnVR0PKDdo8DPbMmPS9es8JyBqxEBuImHJkd6EggAYgVGl56tJbScz2s1yoARI
	 d3lOVgGiUeLA3tYLQP7+O0A4QXHm51eMBx0FVv5K3L9ow6xmPicoZen4AvDaMI1vcjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpmDSHph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349F7606A6A3;
	Thu,  3 Dec 2026 03:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpmDSHph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6761F0089B;
	Thu,  3 Dec 2026 03:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269740;
	bh=X3xb0MbbBy4R/LrpGtKkdhz0/GL8aFcZ0ed/2gsPCNQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QpmDSHphHDX0xz724icVFGTnUQbsfN9MflRAiXgMqS+IEddASzkJuc0fViCCU/7Su
	 np1efSEPqjTQRL2t1uQQAiOclFHd1lvXCJJqJ0NSE3342MKb2UC/KXgQfjtKqFVsmZ
	 fotBEpRZ+/WWDDvqGyWkJtUSGyfRp/j4mQts+vONbdWurylESKycSIyjCW5RtmB7uS
	 IGTZJrnTP72hAfg54pvN1Npnz6KEzjrstGElWh2Vm9SeTXAk6S3YvtUC6j9vZL90rS
	 QA3VyTc3ByW7U5LGFq2mbZfcut1d0VSuXRUgqEO1uDK9RlA0ghgzKrpS6VPpFhDNdr
	 Qfl1LrdZm4tDw==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2] soc: qcom: socinfo: Add missing PMIC identifiers
Date: Wed,  2 Dec 2026 21:48:29 -0600
Message-ID: <179626972599.564856.13829169362871063496.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261110-topic-socinfo_pmics-v2-1-14811aa728c2@oss.qualcomm.com>
References: <20261110-topic-socinfo_pmics-v2-1-14811aa728c2@oss.qualcomm.com>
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


On Tue, 10 Nov 2026 08:58:17 +0100, Konrad Dybcio wrote:
> Many indices within pmic_models[] were skipped. Fill out the ones I was
> able to confirm and leave comments for values which to the best of my
> knowledge are reserved.

Applied, thanks!

[1/1] soc: qcom: socinfo: Add missing PMIC identifiers
      commit: 8ce5e26d7cd1690ee81b0e9143816b6c56f4382f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
