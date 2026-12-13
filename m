Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178518;
	b=CVHUTz+reW1Uoflhs6QYAP1viRgxh28iqh2QB8qbH9ze6HhC5nqnlMQ564sJuqWuTD5y
	 5+ixEnxwGnJEPn1i1Q28JzAhPpRG9IMRZRIvEMvIoiAmMY/Ud3rGlVPBDFV4Z6JBtoLDk
	 BYVwm2CckGxqBs6AZifEQC5J/H/8cq+5QQUFAhYwWSvkFAjRJ2U5hjI7Y1G4C9brXVPzw
	 Diunnq8Y1cDtlXo+r1KVBgrQCOF5p44JHpz6cDIDjuqqaWx7eJOTuM7BcuiGeNrYBFMSh
	 tSniDB+3xqpq3vpZKY5VrRUAoPeAsg/gMz0sxa4Z00nLU6MHBorm20Kmvb+56TeRczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fuvSScoaYGdZ+eqmPdb31FlhMBmnXKv3RwEMd5R5QQA=;
	b=Zdh21ChYxPHKY4XzwxLRQQ0BNIteKhbwj9VdbWL8QwEBw2mTArvpoP61Gh96tEEnjwQl
	 Vser0o1xYM/m4pHT8wn2eXLmPWMdUl3nuOMPLBkJrWnKN/hk7uLI1dHmV+4LffPkhIDn1
	 1mnaxnN7bcD1nouXEOXOuMvsCpX/T/u2zwxfKy0ZTbOkOJ14spuImEEbNMgWz6kl1QPtP
	 +BuBB3k90bOeuwnySRAXDarZfAqt40+0pF45I+w4hIzobQo3xcclJtFtBojkW/h6VpFkx
	 YW3YKO42T/c0SaFe1MB+SKJA9XA1f6YZZnvTMzoHnkFP+1uy3bdqHQStTP9QjkV+9tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaBXifM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F647606A6A4;
	Sun, 13 Dec 2026 16:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaBXifM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851401F01565;
	Sun, 13 Dec 2026 16:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178518;
	bh=fuvSScoaYGdZ+eqmPdb31FlhMBmnXKv3RwEMd5R5QQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HaBXifM4w2THC3ce2hPFt6exq3ruWLiFC7Md7eBof3XAJXzb4ZzJoVtV24PKX/dGR
	 E4l1efZ0gqqhoIQ+t7Gl9J6iRN9eRxjsdZHOmj2KE10rvEbBiRc6OhlMHDy1amc04T
	 ngcalbfi0aCa6X4uVj5xXFfvSr7J+7pkpLNTmowzNeRC8xhIhyXas+hMYfr1D8nB7t
	 Bt672VTO6VZ2EHim0EUTD96k8oFWAme431DvI+oqnKHAXhvY9JyzGatSe9620Zd2WI
	 plLctNCEiewmz3MP0kQjN6gZQqEZRpYuoD+FdUvbao+G1xa+jNAXY4IjBfmCoKWCIx
	 cyQgOjtiNTWYA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] firmware: qcom: scm: Keep VMIDs >= 32 in qcom_scm_assign_mem()
Date: Sun, 13 Dec 2026 10:14:49 -0600
Message-ID: <179717849278.1234987.887748423470560183.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211145753.4046323-1-ramonjesusmiranda@gmail.com>
References: <20261211145753.4046323-1-ramonjesusmiranda@gmail.com>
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


On Fri, 11 Dec 2026 14:57:53 +0000, Ramón Jesús Miranda wrote:
> qcom_scm_assign_mem() collects the new owners in an int, so a destination
> VMID of 32 or more is lost from the bitmap returned through *srcvm. The
> next call then passes the wrong source VMs and the memory cannot be
> assigned back.
> 
> Seen on a Surface Pro 11 (X1E80100): assigning a region to VMID 0x39
> returned *srcvm == 0.
> 
> [...]

Applied, thanks!

[1/1] firmware: qcom: scm: Keep VMIDs >= 32 in qcom_scm_assign_mem()
      commit: ad767897c007a980b91c9c36a1aafe9a66ddba35

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
