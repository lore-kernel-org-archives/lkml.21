Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388017;
	b=AvmVlyecZ6XM8sWkI7eE/XNUUP1tI/+Hwml7XQtfBsPfeMVHuIv4Anh7+PystXHwCDY6
	 6jFoyOI8HOdDvi+wZ037KYwGNk9sjle50bThjaUZE8Bq8XojzKBLsYQ/+FYhB1T5p9PYx
	 9Dslcb/cA2Mj0UoAD6j0x/OB7pX5n0NYh7QrWAH+5TX0BQrNXcCc9rghuhvDfXoR3j51x
	 dR97Z2fDfc+ne7rAR/KEmnPOMTkCOofmMkiaEtJRtvEqPmJ1hQMQSqiC++BUx0ugmjFoh
	 cxuo769epq3oGOnCZF1d9x/TJH0HIKUeHRCJBJ8hQ6iDSo8aVdYwu/suRbkx4/HFuCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7JGvXo3espCEzMOTroNQt3KBTPAIEtZUezW+mU6jHjY=;
	b=VH29zHF/ejRL9teMTRsIhstEQc97DZRaXXarPDOsHn6Aosvx6tygm7L/eX8TdTyT+4Mk
	 3i5kj8FYp6E9mnlvsW2d6FMhz7V73g9JVXFUKHG10JfbuE5TDA+4ZcU2W2WWyzpxpYs0M
	 4b3xjgqNeHQCTD0E09ItvfV+7HjS/o7p2A8msowCxtsHgz5N2gEZmHScjzxJcf5xFQIWB
	 JMFZVWF6Ws2+GiD4c7dGrpU7crEf9LjJPIFgPtFSoEBvy4UDqSwO3+wxXbTsxo4Nvvb14
	 oICk52YElI8afoKHjhA34rzLlM8tiAvgY3KeVmh1hdUrb4OT20rbVxID5m72ve3azBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePvTa26I;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A073606A6A2
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A073606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePvTa26I
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86448194350so829908a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388015; x=1797992815; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7JGvXo3espCEzMOTroNQt3KBTPAIEtZUezW+mU6jHjY=;
        b=ePvTa26ITRIPCHcITjhmObBePpvKpJBx0sXGxzCKEPc0AAm5jv/9DfrvW6Mx6Hj0sT
         Q9knzf9orw6vO+QEqXx1AWUaXKw0jmarPrTni9U7K0ZdhNiiqzySIkkYoVvkrLsaiPSF
         9HIyWU2HmySSEmF0wGQvBS8LN/WcB7+ot4/XF06AHVoyXB3yePnHBHT8rdyrlqivzUR8
         wP4AyZX+Ww9RlMxLYtzkuYtu+GS8cbi/XE6qrvhCiexJ+LYcLDIQIHqD8M9NjXWagKvh
         /VTtJ3e4WEJH7XOLgm4RNpK+rEDgXD+FnvJWUNhAdiWWDbH3779R6XkCH7FbLwpq0+v8
         th3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388015; x=1797992815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JGvXo3espCEzMOTroNQt3KBTPAIEtZUezW+mU6jHjY=;
        b=KmRiMr1K5aAOZe1BFOnSzvE86L0mDgYPMUgC8e+mRXmX1gK92H4qdoFtTMbScuBuI3
         xiDcIOGZXkkN1mvA6Uv+ilKyUIZ4ua3ZjYl21/69PYOkYBEFZR56G4PveUPe29J8oaxE
         zwqK37RznZ8T1Nj4Ov8Lpb27/AluWg8mUOm9pF6pV1OApIU6BjQRrMbKUB8Vylq6IQUa
         RruO5bavcXzl2s2nKTGyen0FRM+xNMqiQUmXlKHS00WfVKFSG2uhh/nsKR4KNfQeIKkm
         QCpgrTgU5PXTKrDStkhzPFU7aCoNFgFvx2uvYEYGYp9T9mnNTMUcj4/NIjK0N12X7RQD
         NCZA==
X-Forwarded-Encrypted: i=1; AL+hErEBtS1sNxG2YfJ4RpBo5JejNXoktJdvipPdLn4g7yJvStiFxEBt3jU80swr0tZvsC3288aEku+ND84+z2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVbIGTeCYPEGO09wk9Xgo1LvuZCHfska+oGsifZlylkxw5yNxj
	orFxntZLtGbosJNKdFJgY6gk31pLl3Dk67jQHIAYR0t5QrdLS5bCTS2E
X-Gm-Gg: AZFdTZd8jkyleE9W681QnFt2uWdj05VrS3YRuIik4gBP8eVClbKFubbnNr/wetN6X6c
	5axRvXfavCqlcAy5rfxDmy+1t8NlCC0Ojim3BiaPZJAMg/4FdxKsfh1RJ3sJhiyzvdAstK2SBUm
	MmkgVGzO3Qoq1dVQjr77WTMTVN3Eu2eQDQvoPvCdWEtpHiB0ewGJNvb3oww5Y/seYXXlLhBX0HJ
	wx2+BPJZPaLKqwxo3P4yi34/MRmohhK70QHcNsDR1vHPm0Ox6Q8HLm6lGUBgk0CDiJAGifudWeW
	SNj0cIgHSUyqNoRkgMAdFhCqP4D/Wo+oo/izJUUuMF/DngQv6DcZT5NT6z09fSbgupcLFBTFoT6
	OmgyE4LXFBMWGGe0hXsorhKs3QCLiSkVlJ2YhQyzfkmw89+y+6j794b9xRO7yOfQVIGf5CnK8cp
	LyZGosTK+L9byxlg9nhUILz/E/732bbAkzf4XcQOkrDaKNEJVZyGNKsgSx7GhmY0mXZshMzDQmj
	9YqA3PYYMNF2nTcXvr9m7O5vNMTTrY5yeFV3FknGnzMQDzm2b0NYI5lfJlmxXelltyzowicQV+L
	wCVECuQsx54642HOmVlU0kV11CELbkcmdFScUnqoVapGGE3syaMI0RZfxFQkOeRdSB+VTivuz2G
	zKuqZNgZNU4KJaEIQtSoxvtRnM/MgsIN6mUS0giwH3GoljX7iB51+A7PgBUsNiVrr8dvSA02glf
	QELDR9AdILw/4B7X3LwdVbv20mTFjBHvlowwkvaCnOuwuhG9LbQprcSwSNuD48qiezVCBqUNEe8
	fs=
X-Received: by 2002:a05:6830:314b:b0:862:9bc2:d39d with SMTP id 46e09a7af769-8661cf56e12mr556038a34.26.1797388015189;
        Tue, 15 Dec 2026 18:26:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:44 -0700
Subject: [PATCH v2 07/16] serial: 8250: account for partial receive DMA
 delivery to TTY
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-7-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

tty_insert_flip_string() can accept fewer bytes than requested when the
flip buffer cannot grow. The DMA receive path advances past the entire
range regardless, but does not record that some bytes were dropped.

Increase buf_overrun by the number of bytes the flip buffer rejected, as
the PIO receive path does for each failed character insertion. Keep rx
accounting for bytes received from hardware and do not retry data after
the DMA buffer has been released.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 783ba6d5a985..a0d4dfd19aaf 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -44,7 +44,7 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 	struct tty_port		*tty_port = &p->port.state->port;
 	struct dma_tx_state	state;
 	enum dma_status		dma_status;
-	int			count;
+	int			count, copied;
 
 	/*
 	 * New DMA Rx can be started during the completion handler before it
@@ -57,7 +57,8 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 
 	count = dma->rx_size - state.residue;
 
-	tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	p->port.icount.buf_overrun += count - copied;
 	p->port.icount.rx += count;
 	dma->rx_running = 0;
 

-- 
2.53.0

