Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796436946;
	b=NNTc/KwFyepx9Il6NloletqhK8asqDRJXVrsb2DyyKxl18ip1bJDeoMaOhQ9tX87rilB
	 lBbuOCQkRwBb2WNeijRK4mKys0cwb1SHe6B4ACtKkGfEG2YmMj+4IQDUNFHvfGo4RyCWC
	 oLtHO3a9tN6UkL5Z80nH9ulDXj6cvMsz1vPNWGeraHiwA3roiBCMbVdne5uQUzfIwA6mT
	 WIXaRam6xaKhfxNHcEayyd4iP6EFUAeQBraQOC1zjjkarBxCEEm8WJK6/1zlkK7hK5/EI
	 wQvdMiYW8jTIHIvtMLcivVOOcUj29P8uVtiMJ7WTn4eIcMlLR85zAKauWXUUe52H6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DiLVe1gMxpheEZJ0A1BpnArFCYONIPYeErO5H9zSFz0=;
	b=2WKkrtVZzu5t7RZn3aOEi1olwffBRv7/0hM3WyFEIBQVGk91ay5KSyK3Sg868II+4qBH
	 AFYSyTUu2KxA1Ny5bqvIU4IyJ+hhPOZwDckDXTaqiFtvcC2o04qkZVQC1EfHUGHddcKp3
	 VknM1uomeHiVeg5jEkoDXfzF9r44n56ALCR29JH1b4cuhKUmQeDtm6Sx3drY046qfBz6R
	 IBKNkF6iJYuOJC+k2DfxwH+oG2i0AAsiUMmh0w9pI0BNBqpATaV2InJhSgcOo+BpLcUd8
	 05tuWws8VRNYDMDYUlbWJka98+3zdtWaPcUKlUuu1m/fMlK1O/5g4ODEPHxBIkO8dNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECkny4KA;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB9B606A32C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 02:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB9B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECkny4KA
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so611652eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 18:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796436945; x=1797041745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiLVe1gMxpheEZJ0A1BpnArFCYONIPYeErO5H9zSFz0=;
        b=ECkny4KA1ZvApcZhP0/UDzzIae5rt6SWXpsTdIJD6+1olVr/7Ggi3wQQsox8FTWZfw
         JV8X06pnOKPPM4viCLQv+2rE6W4NtCihEMjIxQrnR/s2ICiT579JyeYjGWaRVhAxdObD
         ltZWoZxX85Wt8rogMoWU5kVB91zFXOUqcUCQBLjd1kTgwgR1clOx38ojTqsWcDbXKP+P
         CY2Md1FAGy8LRN48urVsGpZgvxK6TQ+zFmZ8DIoVvXw6WlL347fePx15QZXhPqoSxp6l
         QvNY8dxMaAx07wmw08IdlBQUDwyKV3dDUp1u/nQmV/GmRY/CCp+PBk7Mtnet3/zOGy3f
         f/UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796436945; x=1797041745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DiLVe1gMxpheEZJ0A1BpnArFCYONIPYeErO5H9zSFz0=;
        b=czU0wUeNUP3lZrUJZSwoP2+F6HVKwFhsOhUXPA6lPwzpVhM9cWVQtc6iWdaX0KeDDx
         OSW2M/6oMyRN34INaIP/DFUPWv1PRXgVzXre4AwXRxg+xs9YMh2hPx3KldAWWhFxPI1D
         84tjfY2T7bbRVNhvfcuEilMDjKry1UEY3bfZZRaInyEQ8K1bj3vJqrPhhSeM/HTi3q79
         WTow7pl/ksgbQJA2f3is2LCoSFWUmSfXnmwnfEsAqzyKB3wsW8p/lZDdsPf6RtyiuM2l
         znNL3mZf+WM3yEEnIlfNeQucp97W7XAABqbJi2UnwKQ+fJDOcre+Fs2xDpNS4aNc7+wE
         k20g==
X-Forwarded-Encrypted: i=1; AL+hErGlBD5NPXk1v7LVzIjaYP7jEbVJnKFK4IWg0CfPGksPhGE69XgqAkRNpiIl0O6cRr9u1oJuGvTX1SAtRcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2GT1SaQ01AGZytJyqS6nO4hwuoejHUJUl3gfx+qMzZkhX6ZkX
	ESR8CmSI5KNA4BVsHes0Gyf7AnRlTjMS7sArqshUKRJjS5/MiEPpUgEc
X-Gm-Gg: AZFdTZdV2zLGcjSTFzyLRuvvvg+n1/wTk5ntJP1lN4ixALYVy3AD9e8UolSvh6U7HHT
	OLLocPh1YGpgf/x4XW5Ofwyxx1nqlqjnQ5bNILvx3/RmqxMZIC9oHhZ/lhCGnqzu3ZOA3pkrcob
	EBOnkGjNzM3FR8PmGDfKa38Phay4MiBJrR16YjItzoBCx4FmDp1DIKeILjl4dBuefK0E0A89gdY
	vjVvP4ttMjOOw/NX6PjSRP9JTkQ94E77YQrCsaM6mY9HD3yHUgDGTsUq+wZXBCjht8CIAiHcU99
	CCW2GTyojf/2hapsBCQizzsqBTb9Ub8tFJ8nWOYxQLoeT/SC775t6UeqZHFB6ibWRnwetYwd2um
	FwtVUGWZChBIrL27rnTQG7R2HVexXo4+G87I1YDUtYkf9LOi0ptBAEoxhABz+bwhD79fakMo+x4
	G3BTVIDJwurmwnSTHV32WBvk9myIkHAxArWLbZtTxVesSBSbyEvX5uKkScKM+V69MHka8FpmM1S
	Hd5ms1gGs0gzmOLlkLDAHgUcrHrH4MAtPacYa4jI2LlyHm5fyzhGubaLohu2p8K1ziBiq3h7TPi
	w4Vcarf4nB0QTkcVVNeQLm3g2s4tfXnw6+k6kUsKeFzLB8eYbfw/85cKopFsXPapSfG/u+flV+X
	l/2I6UpybxBUmyrJj62krOMsNt0cuUShOXdyo/Vpb
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr3735333eec.3.1796436944650;
        Fri, 04 Dec 2026 18:15:44 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm13029614eec.28.2026.12.04.18.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:15:44 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: akpm@linux-foundation.org,
	brauner@kernel.org
Cc: me@black-desk.cn,
	jannh@google.com,
	jack@suse.cz,
	paul@paul-moore.com,
	oleg@redhat.com,
	adobriyan@gmail.com,
	jstultz@google.com,
	kees+treewide@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH] proc: also check the opener's capability for timerslack_ns
Date: Sat,  5 Dec 2026 02:15:12 +0000
Message-ID: <20261205021512.42028-1-dennylin0707@gmail.com>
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

timerslack_ns_write() checks CAP_SYS_NICE against the task that calls
write() when the target is another task. /proc/<pid>/timerslack_ns is
mode 0666, so a task without the capability can open the file of any
other task, including one owned by root, and have a privileged process
write to that file descriptor, for example a set-user-ID program that
inherits it as standard output. The write then changes the timer slack
of a task that the opener is not allowed to change.

Require the capability from the opener of the file as well as from the
writer: check file_ns_capable() in addition to ns_capable().

Fixes: 5de23d435e88 ("proc: add /proc/<pid>/timerslack_ns interface")
Reported-by: Chen Linxuan <me@black-desk.cn>
Closes: https://lore.kernel.org/all/CAC1kPDNf6CYcwJkQKtP2Rd3xy2MwCz9G-z6ay_GEXAOLK1iO8w@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/proc/base.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index dc3c58478116..bea31e8e8520 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2733,7 +2733,8 @@ static ssize_t timerslack_ns_write(struct file *file, const char __user *buf,
 
 	if (p != current) {
 		rcu_read_lock();
-		if (!ns_capable(__task_cred(p)->user_ns, CAP_SYS_NICE)) {
+		if (!file_ns_capable(file, __task_cred(p)->user_ns, CAP_SYS_NICE) ||
+		    !ns_capable(__task_cred(p)->user_ns, CAP_SYS_NICE)) {
 			rcu_read_unlock();
 			count = -EPERM;
 			goto out;

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.43.0

