Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647497;
	b=uLDTAFoON+Qf5JvZ0Nx+Eiy+DqRvhWYVmZTZH2kes9GFK4h3mgj1QahozGqAojOtGoYF
	 GMWx33k7GWsIADA2CTs6pkxKyybhRt/qVYYtPTAuWQLeBo83mI74+Re1uSBeRG1bfojyt
	 vVCjpqJlzYr1evFmWeIKD3fkEZ5MspXGcu1eRIL6RoF9S9fgyYim1H6c8S2MIMpoll6b0
	 /Z7igByZYkFF8/NF79qUwbfvFLbyeJ8nz7Kr2AtBZsNijv5cMo0kEhbtOHbXH3mlZ9Q32
	 9WsxSHAv0tbnFUs881REqnH4DKh0EBwZvTOUp7C12K1Dw6HMzB9R9U6Y+MO6cbKp4Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
	b=DhDZvZV+5YezPNuno9wtxzfARUnJRWmB/+0V5goIONEE12B5zgVQgXuM28v4V7ziqEOK
	 O4FR25ydBtlNwhutdDGf5weZkKH/B8SkopLQwIbdygcNsaG/ZmOeLBvB0JF1aSV1VgwJo
	 3kidbCbx8KFiVPL8SY6jrqefvzU6bTGWKIaKYRNk0zbf701b5AuJQvDqFgIB0hcoMzbTD
	 vWHGMPhfe8O2sH7JNdNAVhkftvK21oMjgsSJHfSQYZ7lKGPwhf2EGNw54RRmOoCOl0Elh
	 jJBUIbj+pB2JevFbNvhgnTCACa7rJA6tw862735Gdt1jqsIyD4Xdqo8wGz6gr88zMhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtUEwq9y;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF70606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtUEwq9y
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921df8ee95bso23317916d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647496; x=1798252296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=mtUEwq9y0IfSCrGwTCGe7cIPVr4tedz+N6F2dALvPNy7he6cCb6OqZdSQMC4ekQeSX
         MU2SgT892O7weQCsNgWkDlQjoRwryBStUrDrFU0fwUxWk10JImKn8kUOintA5woYpigW
         ebb16Ixyr6lg0i4b1QXkS80WQm1VieXzLSmodoxybnzv2ucPLm3BdbcUj6FjzHBMqugY
         c85xPZprhoVmh0XViXLtUuS/CnVgvR5sxF8jYZfm3+GnY1i0HEUCqXQjch9p/hBsEOrl
         pWAmXj28orp4o096NGGH6Du09SebAM2nQQGa8zFjD+0j20wU760jHMnEk8FTbGSzxwrc
         wnTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647496; x=1798252296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=CqRqF1UzlVjwYvMzn+odlEb8V5jyVKySAFbNEMhPafy4QZ9iU62VQFRphgI8iCDvXe
         4p8mbKomUlIkG4JyBRTII1EiUsPnanFJFyewRWSRJFywKLwC/PLYYNwsKc8uIUaAdhha
         vKcrw4YW1iamQ0gs3cBcZGzL5g28yFSkiN4oHI7mcsXLygSZcJqODrhE9ryXVOIIwFyb
         8F8Sat/TbmYS0TldcOULKaMpUC/SlJZ3Dn2Udcgo3k1rk4e54XxmD6BAyaCiF2U0GHJR
         KNNDbUIjkpJLmUdxmT1f5S7Pqwt0P4+lxCWnP3m1tdwmVwCv/juFUV7CuP3wy07g/5v4
         PACA==
X-Forwarded-Encrypted: i=1; AL+hErHyOyi18AODg8i8IdPRbBuYkgMf0MImF1DU0Z4biXI3osjipVp0MqCc4uMH0KiXYsLGDnGXExgCHS8f9Q0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeDcNMaGr0uwIa0LOJmyEFTnpc6vi6U8RY+EYedVA2ANdL4KBy
	UfCBnxsJossnpPFxnnsnEsPex8vx//LXHN2QToE4hG2YGUgz8I3JcX0/
X-Gm-Gg: AZFdTZfi+PkiETnWV7efRdyBG5sURRdcwR8+FjNIIOWFX8amQNVWsWWJGs2b5SU1MAn
	8nEDGXDGCBXyRyuw9IpNbhHbd7L3NPIMumo1QyI1j1IxAS0dDDXcfMo8ZI+j343zdP14XhnFzNx
	qWtAsfIVmqTga2DCodFncQnhIydzABllONVnqb123bCiU39UaIG0zyr3Jp0LCQgbxBp1HcfIEyD
	2/QCSdRBIISXIrtox9OeybF4Qv7tx9elvnTFF3MRLwjWc/W9AOiOfGNOhMpGmUP+RDIguScMgTR
	gOEJCZG05FJLKYuQUtfcVKVD+IZnHGkIu0ILb3+aqHYrnjMiLHthp4Krs9bBPafHZ2Sp/wsAS0P
	romCUK9HIkSlec4GhUB8hbuozoYZ4U6nYTW5KxWB5TickLouhZBYDIwO5gShioXN/hOzyW0mhZg
	qqT2gdehRv/aB0guFVHchU7Lfyq2lDE087nkdSivZItbPiYkiCRxE8zNIm7Nc21Bv0DiTF8iOMa
	2K3/J9VLT0S7m/AGzHJ0R9fru3qoBX7qb00lTNQsYbXXIgtXxpTiAFSN6Z6SADCRbd4wRAWDbsQ
	JAzSbulZD2Q9RNOHgZ4arwRg5rqM139rANS/6CHuioMSUhHBU/Kz4s3bxJuqdkIUTx6gCtdTAE5
	elTaYfph2/4QFaLJr1QbgaKVyGg==
X-Received: by 2002:a05:6214:e8d:b0:924:4116:8098 with SMTP id 6a1803df08f44-9246ed9d01fmr8955666d6.37.1797647496260;
        Fri, 18 Dec 2026 18:31:36 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef227cdsm2829876d6.16.2026.12.18.18.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:31:35 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Cc: Roman Rus <rus.roman@gmail.com>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
Date: Sat, 19 Dec 2026 05:31:33 +0300
Message-ID: <20261219023133.45-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

netfs_perform_write() faults in the source iov before grabbing the
destination folio, then copies with copy_folio_from_iter_atomic().  The
faulted-in pages are not pinned and can be reclaimed again between the
fault-in and the atomic copy, for example while waiting for the folio or
under memory pressure.  If that happens, the atomic copy can return zero
and netfs_perform_write() returns -EFAULT when no bytes were written in
the syscall, even though the source buffer is valid; retrying the write
with the same buffer succeeds.

This was reported for CIFS buffered writes under memory-cgroup pressure,
where the write fails with -EFAULT after several GiB while the mapped
source buffer remains readable afterwards.  The bug was introduced when
netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
path since then, while CIFS only began routing buffered writes through it
in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
the regression appeared.  On the unpatched kernel the same race can also
end the syscall as a short write.  The failure is reproducible on 9p with
concurrent reclaim of the source pages: write() returns -EFAULT and a
retry of the same buffer succeeds, so the same mechanism can explain the
reported CIFS regression.

Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
drop the folio, reduce the chunk size if allowed, fault the source pages
back in on the next iteration and retry the loop.  Only return -EFAULT
if the source pages cannot be faulted in.

At the minimum chunk size, retries continue until the source pages stay
resident or the task is interrupted.  Each retry passes through
balance_dirty_pages_ratelimited_flags(); when that does not return an
error, cond_resched() allows the task to reschedule.  Signals are checked
after acquiring the folio.  A genuinely unreadable source still returns
-EFAULT at the loop-top prefault when no bytes were written, and partial
progress is returned as a short write.  On the same base kernel with this
patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
the invalid-buffer, resident-buffer, fsync and readback controls passing.

Reported-by: Roman Rus <rus.roman@gmail.com>
Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---

Roman, could you please test this patch against your original CIFS
reproducer? I reproduced the same failure mode on 9p, but have not yet
confirmed the fix with your CIFS workload.

 fs/netfs/buffered_write.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
index 42ca521fcad3..cab03444b9d5 100644
--- a/fs/netfs/buffered_write.c
+++ b/fs/netfs/buffered_write.c
@@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 			break;
 
 		cond_resched();
+		continue;
+
+copy_failed:
+		/*
+		 * The source pages can be reclaimed after the fault-in above,
+		 * e.g. under memory pressure, in which case the atomic copy
+		 * above can return zero.  Drop the folio, fault the source back
+		 * in on the next iteration and retry instead of returning
+		 * -EFAULT.
+		 */
+		folio_unlock(folio);
+		if (max_chunk > PAGE_SIZE)
+			max_chunk /= 2;
+		goto retry;
 	} while (iov_iter_count(iter));
 
 out:
@@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 	_leave(" = %zd [%zd]", written, ret);
 	return written ? written : ret;
 
-copy_failed:
-	ret = -EFAULT;
 error_folio_unlock:
 	folio_unlock(folio);
 	folio_put(folio);
-- 
2.43.0

