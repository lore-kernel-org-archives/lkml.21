Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379117;
	b=ttSV/JVVuemX+R3BelL7QHK3Gx3a32NIofdili9yxMbpTEF5ESMkpaQNxKhoTDHJlJFN
	 dOpI5RGgrOFaUNrfq4D7Pt7gxBTLGy4s7rQofbASXHotL2lKbaVez+AaMQ7qW3h19apIa
	 UswCgFhnoaweJpkjRUaNoyyHtmUs7loyIGUqzKjRJcJcmTs6+nRjeKV+u9js7aKbO+a2p
	 VC0McG/3RyFX+8Nnsh6zYCWc6D69Wd8hJkIcS+YFORj4E0dZT+yJxiBeMErt/z+iK78Wt
	 gMAyDIhspyIsUZRW/mqcBlTDb1H6pvBKyxroPYa2daVpY5b+dZmexO4qIZULoFx6/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1M2q0sL9LUm7v8sK0fC/IW0M0vCBUTFHAyCN4X1rbV8=;
	b=ueg3GswjMTPamAld7bAUFgN/Mn6iT/Qi4G/CppD8jwZCN8ZBqk1PLHslEB6S3vAZXMHA
	 4ev8Iq4pLxwhMRCv+wxEevJjuwbBx+k3a5aDFklWOsbjV+0y9+XNKq9TOcmWuwOq+wCke
	 K6b10jnLAN1atWmWSyTP1MfQ01E25/k9UXgWJ/+CKilaUzSUW+GQfyDgm1JYT+zwWbB0W
	 GiCKtPzJC9773HzbFOYTGMyXSnAIt2AWp0M08o2ohOHgPDYhsdKtB5fDuRfYGAcPe6pma
	 rP6QHZZjDWwkNw+IKURkQgt9JtMMFQvGz0FXtjh0kjK+Hf3KS7py22d9GlYI05AMl7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=HFvnVrG3;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFAB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=HFvnVrG3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so2571570eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797379116; x=1797983916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1M2q0sL9LUm7v8sK0fC/IW0M0vCBUTFHAyCN4X1rbV8=;
        b=HFvnVrG3H064zBlzVFQn/1uWBBYl4vx4lpE2j3RsTEi9wdZ2VUFh7M1Hroy+zTfWot
         ayUopRTbU5NkHrUMvYue09x1bCD5uRP69/+nnLo+tAgndH/TtADxEcVwa5f6EFiNtF/B
         CYrgXgHkUoggrB4nuytuXuq2/iCBjWd7snxpslqv7jt0nHn27ck+mE77jNw7rWAxSvr1
         YPjBGlf+Hl7LaH5jBCnhewaqe07QOQ56JIguLBMAgSl3QMmyko1tl6kL5ltZbvr3/sVx
         3g68xjyxmbwXtZY3XV1CedI2BTe7n6HXHB8FT0E34Lq0v1VxXo9DEupTJRjpT4iKrNDI
         0oQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379116; x=1797983916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1M2q0sL9LUm7v8sK0fC/IW0M0vCBUTFHAyCN4X1rbV8=;
        b=yfx7FqYYVm4TLA+TYtbdXuc4m+B/rrWWngpjNoXEsogRAG/4fccfQ5WmtMVJl/BNwD
         sX2VfSjqronwcn723dURIMHFp5k8ozWp9e+7qhosGrZ2D9rcTQ+5SqfY8v3YNjc/AvLF
         4F/CUmod3OYr2PKoMLWMtvZwA/UK2q4+GkqkoTPxJz+pQ5szWLvI852sJq1hAYcm1842
         50EOtkqZ1aHiGCqByDUZYUdBjz2jAVJb6Xry3q9Pen9CeTLjONuw1xgKP0Zvf+w3veGf
         4M2kB/xzf6QCgIzg9DvNyq/q2BBGQpSRL2R8CpD1P+wFNvysaDFKRLbANBDJ+10a+7NE
         iDRw==
X-Gm-Message-State: AB4q+uHxj/cWRmj4IHEflWpk3q65w235n04eV5vPL6+4zHdFTKDrVMC+
	nFWr5Sub/vPL00eOgXWM6jPNEMB5D/GRi31yirZkzjKdtVjUNI00hHP2jtP/CF83P3M=
X-Gm-Gg: AZFdTZeoThkAZUstuSN4IkxQN629v2nusvR4gtkTtKnnA4BFdnusX1UbTvUbSLH/9ea
	VLXs6Qbtsh89xYwVbETE0jh7Gvrp9zORQrNcCOYMnhGUQJrDTSad+G9Zx04uAAaYP2SfEd6u8NL
	dpdvqnb0/iSonjskgd/VA8M+Do4bETuX0y1jNJk01/WKmflkno/Nd9wB8VWUYH7MpdV0iZgn+4o
	pNs7iOl8YefGlQ4Nw6C7YczlXqjXgRKvNhGUKebU0WO1HTh098ZFksDb9dqX6qJqcrgTRgB0e/3
	p+IV2nR/TH6YC35Xl/EnLMmb0aVNadAeGx2Hgob2rrLaD0Zk9vCeJh6YLW5jVNv5maT0L/2x11G
	6yB3Q5Wfm3vLaVjeSJfM0YVxg2r1cAJd7Qes+TfHlJnqeg+7bTHR3iXrx4BAkeh9CypjrIRHuTS
	xHfxzJOGTZhvBMtb0r1hsM7viiMY01fO5XYzLktCuVcZSgFi5+Q/qZiTjrP+oMqP8EY7/YZYJkS
	QmfYtwTK3wdmfmUTrqkPZurm3TYROr7pwkFNkAK+NNAb1R2QYqTFvCYYn2UkrWXCVVPkM3yFitl
	2/gsQlBtth/vL2rk96N9ioH9uv+uLzyWPWmuJRxC8dcTA/cNgnO2ftfQJ6Zcelivo823TQ0KJe6
	zYx4=
X-Received: by 2002:a05:7300:4352:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38a546f0b49mr1268262eec.28.1797379113984;
        Tue, 15 Dec 2026 15:58:33 -0800 (PST)
Received: from irdv-lubao.dev.purestorage.com ([208.88.158.128])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm8262640eec.1.2026.12.15.15.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:58:33 -0800 (PST)
From: Lucheng Bao <lubao@everpuredata.com>
To: linux-nfs@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	tmenninger@everpuredata.com,
	jcurley@everpuredata.com,
	Lucheng Bao <lubao@everpuredata.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] NFSv4/pNFS: defer LAYOUTRETURN after an unsuccessful OLD_STATEID refresh
Date: Tue, 15 Dec 2026 23:58:17 +0000
Message-Id: <20261215235817.1045228-4-lubao@everpuredata.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215235817.1045228-1-lubao@everpuredata.com>
References: <20261215235817.1045228-1-lubao@everpuredata.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit c16467dc03db ("pnfs: Fix handling of NFS4ERR_OLD_STATEID replies
to layoutreturn") made stateid refresh fail while newer layout segments
remain busy. The standalone LAYOUTRETURN handler still treats this as a
completed return, potentially discarding a pending LAYOUTCOMMIT.

Set rpc_status to -EAGAIN before the existing completion handling so the
release callback defers the return for a live inode. Leave successful
refreshes and inode-teardown behavior unchanged.

On 6.8.0, this change applies without commit bbbff6d5edd1 ("NFSv4/pNFS:
Retry the layout return later in case of a timeout or reboot"), but that
commit and its prerequisites are required for the deferred-release
behavior.

Fixes: c16467dc03db ("pnfs: Fix handling of NFS4ERR_OLD_STATEID replies to layoutreturn")
Cc: stable@vger.kernel.org # See commit message for prerequisites
Signed-off-by: Lucheng Bao <lubao@everpuredata.com>
---

Notes:
    v2: no changes.

 fs/nfs/nfs4proc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index bd2f43b6d772..8af2a56282ca 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -9898,6 +9898,7 @@ static void nfs4_layoutreturn_done(struct rpc_task *task, void *calldata)
 					&lrp->args.range,
 					lrp->args.inode))
 			goto out_restart;
+		lrp->rpc_status = -EAGAIN;
 		fallthrough;
 	default:
 		task->tk_status = 0;
-- 
2.34.1

