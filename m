Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823899;
	b=ErV4VQtTCwYwbTcAcixtwVRHu7e+DJcU65wuENrgrqPPBO3qhygcaps7gQyggFcgSZf7
	 M88y57GajCMQGDkgH7uPz3EFXysmEsvBqw+kzPQo/Lkl4cleqb7ets3y8+Fs7+nFpo6aN
	 aQyoDxo6fEvG8z7FICDvlYclllJYxRaj317SsNJIpcIFKT1Zr+SPPl5pJflpKxj00i4kG
	 sO8sKnfwCcBhO85JCtDsk/G0z6OMY2Xs/kkc1urrRwxYas9fuq5VKo8LTZegtj0T+KqwM
	 LjiTgPFTtjT++ggqBSYN+UwBlEZHGB4y4Cywhfdp4AFr+RiSSA4Qrrp3lV9+CHznBcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823899;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=n6N6/hiyfLeQXfH3Zog9nbmUwNkpTe2Z8Cy4bnFkvZ8=;
	b=EBA8GGAS7knGSJcd9rQYJOJQmWv8V81ZP0p9KD4QB3DGii375xRHbPyZoRIlpnZPTSdD
	 KhHOwGJJlBhIq7BVofKgAzCbMcRvESwFBEqy/rDylmrZUJ5cwG8gm9V7BvcksNFu5N6iq
	 PbyYCe8K6/3aSL1hvLPWSOEP90JwP86WNyGeiArxwWm3KBR2bPuLsKz5/XgpxN98uhlw/
	 X7NFD9+uHQuitGvLu8bQuMoOda+fj030t4MyOpQBoujmMZX1VdkVSo0qkPQO2a2qEy+N9
	 OGzpglzuTNP2BCBx3qEosiFXcnR6u1vkiQik9ZxiLDnfWDgWicX5OGWn1vxmdbpJv0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=jRn2ljqm;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5E9C606A31F;
	Fri,  1 Jan 2027 17:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=jRn2ljqm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=n6N6/hiyfLeQXfH3Zog9nbmUwNkpTe2Z8C
	y4bnFkvZ8=; b=jRn2ljqmF6PM/BOOPatuyBioRjNVz5DcEIXDlyzUDOL5T0bLTA
	wDZ90um3/so0i4O7FrhfrHCmB/1X3BKONJoM9APNQGJdFGZPZtlxfoqVbanrRPf4
	3fTBvHwTfW9Imn3aJZdDww/+yT6nZvDE0OyZW+wYPTdZsr3rB4JH+P5qM=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQCHXEC63zdrYNlTAA--.4648S2;
	Sat, 02 Jan 2027 01:17:47 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Wojciech Drewek <wojciech.drewek@intel.com>,
	Mateusz Polchlopek <mateusz.polchlopek@intel.com>,
	Ben Shelton <benjamin.h.shelton@intel.com>,
	Nicholas Nunley <nicholas.d.nunley@intel.com>,
	Konrad Knitter <konrad.knitter@intel.com>,
	Brett Creeley <brett.creeley@amd.com>,
	Marcin Szycik <marcin.szycik@linux.intel.com>,
	=?UTF-8?q?Vincent=20Choini=C3=A8re?= <choiniere.vincent@hydroquebec.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] ice: devl_lock deadlock between devlink reload and pf->serv_task health reports
Date: Sat,  2 Jan 2027 01:17:39 +0800
Message-ID: <20270101171739.14374-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ywQGZQCHXEC63zdrYNlTAA--.4648S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXryUWrykXFW3trWxXFy8AFb_yoW5KrWUpF
	ZxGFy3Gr97tryIg3Z2qF1UZry5W3s5Jw45Xr13trn3Ca1UAF1Ivry0gFySqFW5C3s3KFy0
	qFy0qr1av3yDAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVW8ZVWrXwCY02Avz4vE14v_Gw
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_
	Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0x
	vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bfg4hUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgQTCWs21LCW7AAAsf

Hi maintainers,

A static concurrency/deadlock analysis tool flagged an AB-BA deadlock in
drivers/net/ethernet/intel/ice/ between devlink reload and devlink
health reporting from pf->serv_task (inspected on mainline commit
ec4bfec84a86). We checked the lock ordering by hand and reproduced
the wait on the Tx hang path in a controlled QEMU test.

Note on Prior Discussion
------------------------
Automated reviews of Vincent Choinière's Tx hang dump patch flagged
this pre-existing lock inversion. Vincent acknowledged it on v2 and
offered to help test a fix.
  https://lore.kernel.org/r/YT4PR01MB64729023ADDEA05B9BDF7F064BE3752@YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM/
On v3 he welcomed a separate fix for the inversion.
  https://lore.kernel.org/r/179414851949.994134.15149868204650152541@kernel.org
  https://lore.kernel.org/r/YT4PR01MB647290B9E40B791D7EC2A7501EE37F2@YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM/

Commit bfa7e6ad25ac fixed the stale skb in the Tx hang dump. We found
no follow-up fix for the lock inversion in the public archives we
checked. We are reporting our runtime observations separately to ask
how best to address the shared locking issue.

Root Cause & Locking Cycle
--------------------------
devlink_nl_reload_doit() holds devl_lock(devlink) across
ice_devlink_reload_down() -> ice_devlink_reinit_down() ->
ice_deinit_dev() (as well as the ice_devlink_reinit_up() rollback path).
ice_deinit_dev() calls ice_service_task_stop(), which waits in
cancel_work_sync(&pf->serv_task).

Concurrently, pf->serv_task (ice_service_task() and
ice_service_task_recovery_mode()) reports Tx hang (2a82874a3b7b), MDD
(bc1027473986), firmware, and port (85d6164ec56d) health events via
devlink_health_report(). Because all four ice health reporters define a
.dump callback, auto_dump is enabled by default and
devlink_health_report() blocks on devl_lock(devlink):

  devlink_nl_reload_doit() [holds devl_lock(devlink)]
    -> ice_devlink_reload_down() -> ice_deinit_dev()
      -> ice_service_task_stop()
        -> cancel_work_sync(&pf->serv_task) [waits for serv_task]

  ice_service_task() / ice_service_task_recovery_mode()
    -> ice_report_{tx_hang,mdd_event}() /
       ice_process_health_status_event()
      -> devlink_health_report()
        -> devl_lock(devlink) [blocks]

Blocking pf->serv_task on devl_lock() can also stall
ice_clean_adminq_subtask(), which devlink flash updates wait on via
ice_aq_wait_for_event().

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module registered ice_tx_hang_reporter_ops on a devlink
instance, held devl_lock(), queued ice_service_task() with a prepared Tx
hang buffer, waited 60 ms, and called ice_deinit_dev(). Lockdep reported
the circular locking dependency and both tasks blocked across our 4.5s
watchdog window.

We exercised only the Tx hang reporter in QEMU. Our observations
about MDD, firmware and port reporting come from code inspection.
We did not run kernel selftests or test on physical Intel E800 hardware.

Design Question
---------------
How would the maintainers prefer to decouple health reporting from
pf->serv_task while preserving Tx hang dump snapshots, fw/port status
visibility for .diagnose/.dump, and ordering with ice_health_clear()
across resets?

Best regards,
Pei Wang

