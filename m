Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195826;
	b=PQlZZuOk26J7uoWcceLwxzJkl/Jb+x624ulffF7C5SfBRiIYgAb5B4sfqmu3/EXCAQsv
	 GVuK+Ecu/XljjKDtpQZO3XlOQgaC+XNXID91AvAcG7GABNR6gOz34o8a2Ztm5IuzA3U3m
	 fmkbPiSIrocqS8IVRccJiDBBzsPDbMAP8DsHBj3g9NPF8HTn0rQYU9OkQfteVYGV5H2t4
	 z47etmqT/mtRoYGNnNNnFz8FLrlb7lLfygK5K8R0NjAtniwg8rGkoGs6hQ3WvXfEx6r1e
	 Ai8MvyVDbS3VwkrsxS6JPFcvem76z2+kKHTCS+G3Me8GStLQIgPGpofS7SQZiZoFXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195826;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=dsrWJDaUMWhSCB8XBLm7QecFozdX6bSdx9oEx/+K1GQ=;
	b=gpNTkDM5ZwTS+u+3dYOnls+6UhIYdbwJR2Ei7cC9HIHDQO+kLD/nqedNiw3OscHM9Z00
	 LkIxBG5ut9XJzRvV0dbF2HLiK44n4B0gJskprdZkSA1Tx60YK9qF4gZI1wpqpoQ2ayuF5
	 CbMI8phC/j/ofwrVvi+SbiK96wF2XWEJgsrqO2P5mj9+jYyX3D5srxevAUN1Y9WjqtiMJ
	 Hwk028/oyNUtW+GvoBQVlHgwWQSTVSBAzSmMHmfntZZm/KIbEXcwcmlbMLzt+YrRClnMX
	 ba+ySMnxsel5tXwm8TeJph8iQKGkqs+H0eNuEa7szQ6w7uRjdWjRwCwSyZfAnHHQ6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iMcXBN2S;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D927C606A33D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D927C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iMcXBN2S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796195826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dsrWJDaUMWhSCB8XBLm7QecFozdX6bSdx9oEx/+K1GQ=;
	b=iMcXBN2SBtYCqVHE80bsClvWiVUOGg0F3T0A5M2aYWTB0wU1+bpoZ/51UGK7n+pAClvcJD
	w5XA58OTKgT2ErCIP7LNOOdXHBBrV6hC4DZs6A2yIsWXAHljoyiyt4NEFwxOTOzpvBh8qn
	GIRchjXDsUJolbO9pAs4LPH6Zp/Pjj0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-364-tE2RlMBUNZin0bBhR1Rb0g-1; Wed,
 2 Dec 2026 07:17:00 +0000
X-MC-Unique: tE2RlMBUNZin0bBhR1Rb0g-1
X-Mimecast-MFC-AGG-ID: tE2RlMBUNZin0bBhR1Rb0g_1796195818
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6C4BC1935D34;
	Wed,  2 Dec 2026 07:16:57 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D3CC818088B2;
	Wed,  2 Dec 2026 07:16:51 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Simon Horman <horms@kernel.org>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Grzegorz Nitka <grzegorz.nitka@intel.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Wojciech Drewek <wojciech.drewek@intel.com>,
	Marcin Szycik <marcin.szycik@linux.intel.com>,
	Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
	Ivan Vecera <ivecera@redhat.com>,
	Alice Michael <alice.michael@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	Patryk Holda <patryk.holda@intel.com>,
	Rinitha S <sx.rinitha@intel.com>,
	Aaron Ma <aaron.ma@canonical.com>,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v7 1/4] ice: stop the service task before the PF is unloaded
Date: Wed,  2 Dec 2026 08:16:37 +0100
Message-ID: <20261202071642.2527605-2-poros@redhat.com>
In-Reply-To: <20261202071642.2527605-1-poros@redhat.com>
References: <20261202071642.2527605-1-poros@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

Commit 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit
paths") moved the service task stop and the cancel of the AdminQ event
waiters from after ice_free_vfs() to the end of ice_remove(). Since then
a queued or running service task can still walk pf->vsi[] while
ice_remove_arfs(), ice_unload() and ice_deinit() free the aRFS filters,
the netdev, the LAG and the VSIs. A last run that takes longer than a
timer period also arms the service timer again after the stop at the
end has deleted it, and the timer then fires after the PF is freed.

Stop the service task and cancel the waiters after ice_free_vfs() again,
and make that stop final. The new ice_service_task_shutdown() also
disables the work and shuts the timer down, so a caller that passed the
ICE_SERVICE_DIS test before the stop can no longer queue the work, and
a run in progress can no longer arm the timer after its delete. The
recovery mode branch of ice_remove() gets the same final stop. The stop
in ice_deinit_dev() stays for its other callers. As
before that commit, a devlink flash that is still running when the
driver is removed fails, at the latest when its next AdminQ wait times
out.

This only hardens the removal path. ice_devlink_reinit_down() and the
error paths of ice_probe() and ice_devlink_reinit_up() also tear the PF
down before they stop the service task, all three are older than that
commit and are not changed here.

Found by AI code review. Validated on an E810-C (FW 8.1.1, ICE COMMS
package 1.3.55.0) with a test-only 12 s delay in ice_sync_fltr_subtask()
after it took the VSI pointer, armed right before a promisc change and
rmmod ice. Without this patch KASAN reports a slab-use-after-free in
ice_vsi_fltr_changed() on the freed main VSI, and the kernel then faults
in call_timer_fn() on the timer function of the unloaded module. With it
rmmod waits for the run and nothing is reported. Also tested by removing
the driver during switchdev sessions and with four VFs bound to iavf. No
kernel selftests cover this.

Fixes: 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")
Signed-off-by: Petr Oros <poros@redhat.com>
---
v7:
- The stop after ice_free_vfs() is final now, it also disables the work
  and shuts the timer down, so the work can no longer be queued after
  the stop and the timer can no longer be armed. The recovery mode
  branch of ice_remove() gets the same final stop.
- The message no longer says the stop in ice_deinit_dev() deletes a
  timer, the shutdown already did, and it names the error path of
  ice_devlink_reinit_up() among the paths that are not changed here.
- Dropped the Reviewed-by tags because the code changed.

v6: https://lore.kernel.org/all/20261130132107.1177185-2-poros@redhat.com/
v5: https://lore.kernel.org/all/20261127085714.1207361-2-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice_main.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 47c6798c97e8f1..b05eda1bf50ae7 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -1707,6 +1707,22 @@ static int ice_service_task_stop(struct ice_pf *pf)
 	return ret;
 }
 
+/**
+ * ice_service_task_shutdown - stop the service task for PF removal
+ * @pf: board private structure
+ *
+ * A caller that passed the ICE_SERVICE_DIS test before the stop can
+ * still queue the work after it, and a run in progress can arm the
+ * timer after its delete. The PF is going away, so make both
+ * permanently dead, nothing restarts them.
+ */
+static void ice_service_task_shutdown(struct ice_pf *pf)
+{
+	ice_service_task_stop(pf);
+	disable_work_sync(&pf->serv_task);
+	timer_shutdown_sync(&pf->serv_tmr);
+}
+
 /**
  * ice_service_task_restart - restart service task and schedule works
  * @pf: board private structure
@@ -5375,7 +5391,7 @@ static void ice_remove(struct pci_dev *pdev)
 	}
 
 	if (ice_is_recovery_mode(&pf->hw)) {
-		ice_service_task_stop(pf);
+		ice_service_task_shutdown(pf);
 		scoped_guard(devl, priv_to_devlink(pf)) {
 			ice_deinit_devlink(pf);
 		}
@@ -5387,6 +5403,9 @@ static void ice_remove(struct pci_dev *pdev)
 		ice_free_vfs(pf);
 	}
 
+	ice_service_task_shutdown(pf);
+	ice_aq_cancel_waiting_tasks(pf);
+
 	if (!ice_is_safe_mode(pf))
 		ice_remove_arfs(pf);
 
@@ -5407,7 +5426,6 @@ static void ice_remove(struct pci_dev *pdev)
 	ice_deinit_hw(&pf->hw);
 
 	ice_deinit_dev(pf);
-	ice_aq_cancel_waiting_tasks(pf);
 	set_bit(ICE_DOWN, pf->state);
 }
 
-- 
2.56.1

